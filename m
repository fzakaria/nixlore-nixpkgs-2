From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc49: mark unsupported on aarch64-darwin
Date: Sun, 21 Aug 2022 04:44:16 +0000
Message-ID: <187646.rc950785946@nixpkgs.nixlore.dev>
In-Reply-To: <187646.rc950768179@nixpkgs.nixlore.dev>
References: <187646@nixpkgs.nixlore.dev> <187646.rc950768179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187646#discussion_r950785946
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/4.9/default.nix b/pkgs/development/compilers/gcc/4.9/default.nix
> @@ -329,6 +329,7 @@ stdenv.mkDerivation ({
>      maintainers = with lib.maintainers; [ veprbl ];
>  
>      platforms = lib.platforms.unix;
> +    badPlatforms = [ "aarch64-darwin" ];

I can fix the syntax if it's incorrect. I'm not sure what it should be – I copied it from other places and it works on my M1 machine.
