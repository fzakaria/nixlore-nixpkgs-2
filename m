From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Wed, 22 Mar 2023 19:25:17 +0000
Message-ID: <217428.rc1145303778@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1145303778
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -72,6 +72,7 @@ rec {
>      isCygwin       = { kernel = kernels.windows; abi = abis.cygnus; };
>      isMinGW        = { kernel = kernels.windows; abi = abis.gnu; };
>      isWasi         = { kernel = kernels.wasi; };
> +    isEmscripten = { kernel = kernels.emscripten; };

Please make sure to keep alignment intact if the surrounding code is using it.
