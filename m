From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 14:35:09 +0000
Message-ID: <118232.rc636970222@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc636861043@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc636861043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r636970222
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,281 @@
> [...]
> +    shell_version_map: Dict[str, Dict[str, str]] = generate_extension_versions(shell_version_map, uuid)  # type: ignore
> +
> +    # No compatible versions found
> +    if not shell_version_map:
> +        return None
> +
> +    # Fetch a human-readable name for the package. If it is already taken by some package,
> +    # append an ID number to make it unique. This is the first thing we have to do, as the filtering

Outdated comment from a previous approach to deal with that problem.
