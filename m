From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miopengemm: init at 5.3.1
Date: Thu, 03 Nov 2022 14:01:31 +0000
Message-ID: <199312.rc1012942394@nixpkgs.nixlore.dev>
In-Reply-To: <199312.patch.2499cac8e0ba@nixpkgs.nixlore.dev>
References: <199312@nixpkgs.nixlore.dev> <199312.patch.2499cac8e0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199312#discussion_r1012942394
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miopengemm/default.nix b/pkgs/development/libraries/miopengemm/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +, doxygen ? null
> +, sphinx ? null
> +, python3Packages ? null
> +, openblas ? null
> +, buildDocs ? false
> +, buildTests ? false
> +, buildBenchmarks ? false
> +, rocmVersion ? "5.3.1" # MIOpenGEMM depends on specific ROCm versions per-release

Same as on the other PRs, use `hip.version` directly.
