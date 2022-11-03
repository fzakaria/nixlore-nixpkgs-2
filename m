From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocfft: init at 1.0.18-5.3.1
Date: Thu, 03 Nov 2022 14:00:23 +0000
Message-ID: <197693.rc1012940805@nixpkgs.nixlore.dev>
In-Reply-To: <197693.patch.9e0028a95890@nixpkgs.nixlore.dev>
References: <197693@nixpkgs.nixlore.dev> <197693.patch.9e0028a95890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197693#discussion_r1012940805
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocfft/default.nix b/pkgs/development/libraries/rocfft/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +, gtest ? null
> +, boost ? null
> +, fftw ? null
> +, fftwFloat ? null
> +, llvmPackages ? null
> +, buildTests ? false
> +, buildBenchmarks ? false
> +, rocmVersion ? "5.3.1" # rocFFT depends on specific ROCm versions per-release

Same as on the other PRs, use `hip.version` directly.
