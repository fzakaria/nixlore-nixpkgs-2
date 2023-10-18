From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Wed, 18 Oct 2023 18:27:17 +0000
Message-ID: <257760.rc1364342699@nixpkgs.nixlore.dev>
In-Reply-To: <257760.rc1359459409@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev> <257760.rc1359459409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#discussion_r1364342699
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +, config
> +, cudaSupport ? config.cudaSupport
> +, cudaPackages ? { }
> +
> +, rocmSupport ? false
> +, hip
> +, hipblas
> +, rocblas

Thanks, fixed.
