From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Sun, 12 Nov 2023 20:54:12 +0000
Message-ID: <186462.rc1390480670@nixpkgs.nixlore.dev>
In-Reply-To: <186462.rc1350683832@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.rc1350683832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1390480670
X-GitHub-Login: apraga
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

Thanks for pointing that out. I've cleaned up unnecessary changes in kent in the new version.
