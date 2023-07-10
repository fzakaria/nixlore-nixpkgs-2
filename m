From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 10 Jul 2023 20:15:41 +0000
Message-ID: <217428.rc1258870831@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1258870831
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/emscripten-cmake-hook.sh b/pkgs/build-support/setup-hooks/emscripten-cmake-hook.sh
> @@ -0,0 +1,9 @@
> [...]
> +    cmakeFlagsArray+=(
> +        "-DCMAKE_TOOLCHAIN_FILE=@emscripten@/share/emscripten/cmake/Modules/Platform/Emscripten.cmake"
> +    )
> +}
> +
> +addEnvHooks "$hostOffset" addEmscriptenCMakeEnv
> +
> +

trailing newlines should be removed
