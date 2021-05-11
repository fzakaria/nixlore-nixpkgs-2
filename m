From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Tue, 11 May 2021 08:54:13 +0000
Message-ID: <118232.rc629978731@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r629978731
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    "floatingDock@sun.wxg@gmail.com" = "floating-dock";
> +    "floating-dock@nandoferreira_prof@hotmail.com" = "floating-dock-2";
> +
> +    # That extension is broken because of https://github.com/NixOS/nixpkgs/issues/118612
> +    "flypie@schneegans.github.com" = null;
> +  };
> +
> +  # Take all extensions from the index that match the gnome version, build them and put them into an attrset that is ready to go into nixpkgs

This does not seem to produce an attrset.
