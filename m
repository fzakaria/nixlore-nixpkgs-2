From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Tue, 30 Mar 2021 20:05:43 +0000
Message-ID: <118000.rc604396100@nixpkgs.nixlore.dev>
In-Reply-To: <118000.patch.155f9f8e0a51@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev> <118000.patch.155f9f8e0a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#discussion_r604396100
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

Any Darwin users willing to check this? I think this was made conditional on «not Darwin» for 1.5
