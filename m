From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bzip2: add symlink libbz2.so.1.0
Date: Wed, 23 Mar 2022 07:28:49 +0000
Message-ID: <163217.rc832932697@nixpkgs.nixlore.dev>
In-Reply-To: <163217.rc832931992@nixpkgs.nixlore.dev>
References: <163217@nixpkgs.nixlore.dev> <163217.rc832931992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163217#discussion_r832932697
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -44,6 +44,10 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  postInstall = ''
> +    ln -s libbz2.so.1.0.* $out/lib/libbz2.so.1.0

I started my own build just now.
