From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Fri, 17 Nov 2023 11:21:53 +0000
Message-ID: <186462.rc1397118190@nixpkgs.nixlore.dev>
In-Reply-To: <186462.rc1350683832@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.rc1350683832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1397118190
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -24,16 +25,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libpng libuuid zlib bzip2 xz openssl curl libmysqlclient ];
>  
> -  patchPhase = ''
> -    runHook prePatch

> Thanks for pointing that out. I've cleaned up unnecessary changes in kent in the new version.

Your cleanup may have some sense, but if you'd let it go, you'd spare at least 1 rebuild from this PR, and you'd make the diffstat smaller.
