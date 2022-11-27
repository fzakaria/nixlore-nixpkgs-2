From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocsolver: init at (WIP)
Date: Sun, 27 Nov 2022 20:31:53 +0000
Message-ID: <202705.rc1033005722@nixpkgs.nixlore.dev>
In-Reply-To: <202705.patch.70dec90b31b6@nixpkgs.nixlore.dev>
References: <202705@nixpkgs.nixlore.dev> <202705.patch.70dec90b31b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202705#discussion_r1033005722
X-GitHub-Login: SuperSandro2000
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

Then version should be equal to rocmVersion
