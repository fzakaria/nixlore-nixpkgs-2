From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Wed, 31 Mar 2021 07:39:35 +0000
Message-ID: <118000.rc604665023@nixpkgs.nixlore.dev>
In-Reply-To: <118000.rc604396100@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev> <118000.rc604396100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#discussion_r604665023
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
> @@ -0,0 +1,164 @@
> [...]
> +      "ARCH=${arch}"
> +      "MARCH=${march}"
> +      "JULIA_CPU_TARGET=${cpuTarget}"
> +      "PREFIX=$(out)"
> +      "prefix=$(out)"
> +      "SHELL=${stdenv.shell}"
> +
> +      "USE_SYSTEM_BLAS=1"

I don't really think there is a difference here between Julia versions, so probably it's better to apply this change here as well.
