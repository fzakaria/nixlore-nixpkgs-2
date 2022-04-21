From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnomeExtensions: improve update script
Date: Thu, 21 Apr 2022 19:20:06 +0000
Message-ID: <168981.rc855522623@nixpkgs.nixlore.dev>
In-Reply-To: <168981.patch.d4268e79530b@nixpkgs.nixlore.dev>
References: <168981@nixpkgs.nixlore.dev> <168981.patch.d4268e79530b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168981#discussion_r855522623
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -48,28 +51,35 @@ def fetch_extension_data(uuid: str, version: str) -> Tuple[str, str]:
>      uuid = uuid.replace("@", "")
>      url: str = f"https://extensions.gnome.org/extension-data/{uuid}.v{version}.shell-extension.zip"
>  
> -    # Yes, we download that file three times:
> +    # TODO remove when Vitals@CoreCoding.com version != 53

Maybe also mention it is missing `manifest.json`.
