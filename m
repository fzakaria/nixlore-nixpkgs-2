From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libical: 3.0.8 -> 3.0.9 (fix build on staging)
Date: Sun, 14 Feb 2021 22:57:20 +0000
Message-ID: <113156.rc575878034@nixpkgs.nixlore.dev>
In-Reply-To: <113156.patch.aed768961978@nixpkgs.nixlore.dev>
References: <113156@nixpkgs.nixlore.dev> <113156.patch.aed768961978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113156#discussion_r575878034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libical/default.nix b/pkgs/development/libraries/libical/default.nix
> @@ -75,12 +75,6 @@ stdenv.mkDerivation rec {
>      # Will appear in 3.1.0
>      # https://github.com/libical/libical/issues/350
>      ./respect-env-tzdir.patch
> -    # Export src-generator binary for use while cross-compiling
> -    # https://github.com/libical/libical/pull/439
> -    (fetchpatch {

Please remove fetchpatch from inputs.
