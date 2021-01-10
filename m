From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sile:_0.10.12_=E2=86=92_0.10.13?=
Date: Sun, 10 Jan 2021 07:50:16 +0000
Message-ID: <105438.rc554527320@nixpkgs.nixlore.dev>
In-Reply-To: <105438.patch.c33c9cefe3b2@nixpkgs.nixlore.dev>
References: <105438@nixpkgs.nixlore.dev> <105438.patch.c33c9cefe3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105438#discussion_r554527320
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -109,6 +109,7 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = "https://sile-typesetter.org/";
>      platforms = platforms.unix;
> +    broken = stdenv.isDarwin;   # https://github.com/NixOS/nixpkgs/issues/23018

@marsam how is this related to [the build errors we got on darwin](https://github.com/NixOS/nixpkgs/pull/105438#issuecomment-735791712)?
