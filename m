From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 10:38:52 +0000
Message-ID: <118232.rc636817635@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r636817635
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,281 @@
> [...]
> +for shell_version in supported_versions.keys():
> +    package_name_registry[shell_version] = {}
> +
> +
> +def fetch_extension_data(uuid: str, version: str) -> Tuple[str, str]:
> +    """
> +    Download the extension and hash it. We use `nix-prefetch-url` for this for efficiency reasons
> +    Returns a tuple with the hash (Nix-compatible) of the zip file and the hex-encoded content of its metadata.json.

zip file → zip file contents
