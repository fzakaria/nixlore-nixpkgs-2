From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: move --enable-deterministic-archives flag into GNU wrapper
Date: Sat, 18 Sep 2021 12:17:39 +0000
Message-ID: <138289.rc711582869@nixpkgs.nixlore.dev>
In-Reply-To: <138289.rc711198321@nixpkgs.nixlore.dev>
References: <138289@nixpkgs.nixlore.dev> <138289.rc711198321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138289#discussion_r711582869
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -375,12 +375,7 @@ in
>        targetPlatform = localSystem;
>        inherit config;
>  
> -      preHook = ''
> -        # Make "strip" produce deterministic output, by setting
> -        # timestamps etc. to a fixed value.
> -        commonStripFlags="--enable-deterministic-archives"

Done.
