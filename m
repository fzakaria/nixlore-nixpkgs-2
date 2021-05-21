From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 15:24:22 +0000
Message-ID: <118232.rc637006839@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r637006839
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
> @@ -0,0 +1,54 @@
> +{ pkgs, lib, stdenv, fetchzip, xxd }:
> +
> +let
> +
> +  buildGnomeExtension = {
> +    # Every gnome extension has a UUID. It's the name of the extension folder once unpacked
> +    # and can always be found in the metadata.json of every extension.
> +      uuid

BTW, with indented attrs, you might want to use trailing commas: https://github.com/nix-community/nixpkgs-fmt/issues/248
