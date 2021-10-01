From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocl-icd: 2.2.10 -> 2.3.1
Date: Fri, 01 Oct 2021 21:48:47 +0000
Message-ID: <139969.rc720557618@nixpkgs.nixlore.dev>
In-Reply-To: <139969.rc719794832@nixpkgs.nixlore.dev>
References: <139969@nixpkgs.nixlore.dev> <139969.rc719794832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139969#discussion_r720557618
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
> @@ -1,15 +1,25 @@
> [...]
> +, addOpenGLRunpath
> +, autoreconfHook
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "ocl-icd";
> -  version = "2.2.10";
> +  version = "2.2.13";

I wanted to cheat a bit and rely on the bot for automatic update once we point it an up to date repo :) Split commit in two: switch homepage without release increment and updated release separately (in unlikely case of the needed revert).
