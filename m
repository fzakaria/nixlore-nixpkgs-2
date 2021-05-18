From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Tue, 18 May 2021 18:13:52 +0000
Message-ID: <118232.rc634635606@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc634339654@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc634339654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r634635606
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,278 @@
> [...]
> +
> +
> +def generate_extension_versions(
> +    extension_version_map: Dict[str, str], uuid: str
> +) -> Dict[str, Dict[str, str]]:
> +    """
> +    Takes in a mapping from shell versions to extension versions and transforms it the way we need it:
> +    - Only take one extension version per Gnome Shell major version (as per `supported_versions`)

Always, unless referring to a package name (but those are all lowercase and words separated by dashes).
