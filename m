From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 15:50:26 +0000
Message-ID: <118232.rc637024669@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r637024669
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,291 @@
> [...]
> +    raw_extensions = scrape_extensions_index()
> +
> +    logging.info(f"Downloaded {len(raw_extensions)} extensions. Processing …")
> +    processed_extensions: List[Dict[str, Any]] = []
> +    for num, raw_extension in enumerate(raw_extensions):
> +        processed_extension = process_extension(raw_extension)
> +        if processed_extension:
> +            processed_extensions += [processed_extension]

append
