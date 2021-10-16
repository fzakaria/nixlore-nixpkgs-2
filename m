From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sat, 16 Oct 2021 20:46:19 +0000
Message-ID: <141913.rc730311698@nixpkgs.nixlore.dev>
In-Reply-To: <141913.patch.3c3fc76c1353@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev> <141913.patch.3c3fc76c1353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#discussion_r730311698
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
> @@ -166,6 +153,8 @@ stdenv.mkDerivation rec {
>  
>    NIX_LDFLAGS = "-lpthread";
>  
> +  FLATPAK_BINARY="flatpak"; # FIXME: This needs to be present during runtime?

What's the correct way to add `FLATPAK_BINARY` env during runtime? I think that's necessary for obsoleting `use-flatpak-from-path.patch`
