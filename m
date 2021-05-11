From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Tue, 11 May 2021 08:46:52 +0000
Message-ID: <118232.rc629973083@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r629973083
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  # Index of all scraped extensions (with supported versions)
> +  extensionsIndex = lib.importJSON ./extensions.json;
> +
> +  # A list of UUIDs that have the same pname and we need to rename them
> +  # MAINTENANCE:
> +  # - Every item from ./collisions.json (for the respective Shell version) should have an entry in here
> +  # - Set the value to `null` for filtering (duplicate or unmaintained extensions)
> +  # - Sort the entries in order of appearance (check the number in the URL to their extensions.gnome.org page)

Order of appearance where? In the `extensions.json`? Are they ordered by their id in the extension portal?
