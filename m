From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Tue, 18 May 2021 12:45:51 +0000
Message-ID: <118232.rc634341564@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r634341564
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,278 @@
> [...]
> +
> +def generate_extension_versions(
> +    extension_version_map: Dict[str, str], uuid: str
> +) -> Dict[str, Dict[str, str]]:
> +    """
> +    Takes in a mapping from shell versions to extension versions and transforms it the way we need it:
> +    - Only take one extension version per Gnome Shell major version (as per `supported_versions`)
> +    - Filter out versions that support old Gnome versions

Should this say “only support”?
