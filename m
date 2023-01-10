From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.17 -> 3.1.24
Date: Tue, 10 Jan 2023 16:32:49 +0000
Message-ID: <206005.rc1066003199@nixpkgs.nixlore.dev>
In-Reply-To: <206005.rc1047955336@nixpkgs.nixlore.dev>
References: <206005@nixpkgs.nixlore.dev> <206005.rc1047955336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206005#discussion_r1066003199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -2,31 +2,39 @@
> [...]
> -    yarnNix = ./yarn.nix;
> +    inherit pname version src;
> +
> +    npmDepsHash = "sha256-ejuHR2BpAUStWjuvQuGE6ko4byF4GBl6FJBshxlknQk=";
> +
> +    # Do not build.
> +    buildPhase = ''
> +      echo no build

dontBuild is it probaby.
