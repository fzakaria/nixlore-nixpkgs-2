From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocsolver: init at (WIP)
Date: Mon, 28 Nov 2022 04:43:22 +0000
Message-ID: <202705.rc1033122656@nixpkgs.nixlore.dev>
In-Reply-To: <202705.rc1033005722@nixpkgs.nixlore.dev>
References: <202705@nixpkgs.nixlore.dev> <202705.rc1033005722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202705#discussion_r1033122656
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocsolver/default.nix b/pkgs/development/libraries/rocsolver/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ] ++ lib.optionals buildBenchmarks [
> +    "benchmark"
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "ROCmSoftwarePlatform";
> +    repo = "rocSOLVER";
> +    rev = "rocm-${finalAttrs.rocmVersion}";

Either that just changed I had a major derp. I'll fix it.
