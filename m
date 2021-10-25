From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "coreutils: 8.32 -> 9.0" for darwin only
Date: Mon, 25 Oct 2021 13:26:19 +0000
Message-ID: <142836.rc735596860@nixpkgs.nixlore.dev>
In-Reply-To: <142836.rc735594086@nixpkgs.nixlore.dev>
References: <142836@nixpkgs.nixlore.dev> <142836.rc735594086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142836#discussion_r735596860
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4212,7 +4212,10 @@ with pkgs;
>  
>    cpcfs = callPackage ../tools/filesystems/cpcfs { };
>  
> -  coreutils = callPackage ../tools/misc/coreutils { };
> +  coreutils = if !stdenv.isDarwin then

updated
