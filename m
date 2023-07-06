From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Thu, 06 Jul 2023 01:16:57 +0000
Message-ID: <217428.rc1253807984@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200877858@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200877858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1253807984
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/cc.nix b/pkgs/development/compilers/emscripten/cc.nix
> @@ -0,0 +1,55 @@
> [...]
> +  dontBuild = true;
> +  dontConfigure = true;
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  unpackPhase = ''
> +    src=$PWD

I just copied this from `pkgs/build-support/bintools-wrapper/default.nix`. How would I use `srcRoot` instead?
