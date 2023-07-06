From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Thu, 06 Jul 2023 01:09:18 +0000
Message-ID: <217428.rc1253804985@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200866251@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200866251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1253804985
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/emscripten.nix b/pkgs/development/compilers/emscripten/emscripten.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/emscripten-core/emscripten";
> +    description = "An LLVM-to-JavaScript Compiler";
> +    platforms = platforms.all;

This matches `platforms.all` in the existing `emscripten` package.
