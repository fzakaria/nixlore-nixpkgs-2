From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libical: 3.0.8 -> 3.0.9 (fix build on staging)
Date: Mon, 15 Feb 2021 13:41:28 +0000
Message-ID: <113156.rc576199651@nixpkgs.nixlore.dev>
In-Reply-To: <113156.rc575878034@nixpkgs.nixlore.dev>
References: <113156@nixpkgs.nixlore.dev> <113156.rc575878034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113156#discussion_r576199651
X-GitHub-Login: Mic92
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

done.
