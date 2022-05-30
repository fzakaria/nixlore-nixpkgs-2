From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Mon, 30 May 2022 01:40:39 +0000
Message-ID: <175358.rc884361996@nixpkgs.nixlore.dev>
In-Reply-To: <175358.patch.629e1e38c39e@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev> <175358.patch.629e1e38c39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#discussion_r884361996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
> @@ -2,13 +2,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "WebAssembly";
>      repo = "binaryen";
>      rev = "version_${version}";
> -    sha256 = "sha256-UlktpY9tyjYNkmiBZM42QGg67kcPo7VDy2B4Ty1YIew=";
> +    sha256 = "sha256-CcGxPBdUiNLfMjjJKFMdDvaIrHvf2M/gCub4JBw4+8c=";
> +    fetchSubmodules = true;

We should use our googletest instead.
