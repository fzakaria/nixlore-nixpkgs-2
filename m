From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: 7.3.2 -> 8.2.0
Date: Sat, 08 Aug 2020 04:00:40 +0000
Message-ID: <94886.rc467358037@nixpkgs.nixlore.dev>
In-Reply-To: <94886.patch.053de64879a7@nixpkgs.nixlore.dev>
References: <94886@nixpkgs.nixlore.dev> <94886.patch.053de64879a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94886#discussion_r467358037
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
> @@ -46,7 +47,7 @@ stdenv.mkDerivation rec {
>    buildPhase = ''
>      # This is an unfortunate name, but it's actually how to build a release
>      # binary for BuckleScript
> -    node scripts/install.js
> +    npm run postinstall

:+1: I suppose this is more maintainable.
