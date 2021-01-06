From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pillow: Add libxcb support, convert to generic; pythonPackages.pillow-simd: Init at 7.0.0.post3
Date: Wed, 06 Jan 2021 09:45:48 +0000
Message-ID: <108098.rc552471503@nixpkgs.nixlore.dev>
In-Reply-To: <108098.rc552460172@nixpkgs.nixlore.dev>
References: <108098@nixpkgs.nixlore.dev> <108098.rc552460172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108098#discussion_r552471503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-simd/default.nix b/pkgs/development/python-modules/pillow-simd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://python-pillow.github.io/pillow-perf/";
> +    description = "The friendly PIL fork - SIMD version";
> +    longDescription = ''
> +      Pillow-SIMD is "following" Pillow. Pillow-SIMD versions are 100% compatible drop-in replacements for Pillow of the same version.
> +
> +      SIMD stands for "single instruction, multiple data" and its essence is in performing the same operation on multiple data points simultaneously by using multiple processing elements. Common CPU SIMD instruction sets are MMX, SSE-SSE4, AVX, AVX2, AVX512, NEON.

I don't have arm hardware capable of compiling without freezing.
