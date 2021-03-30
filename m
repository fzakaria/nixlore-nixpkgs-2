From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Tue, 30 Mar 2021 23:32:35 +0000
Message-ID: <118000.rc604497123@nixpkgs.nixlore.dev>
In-Reply-To: <118000.rc604396100@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev> <118000.rc604396100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#discussion_r604497123
X-GitHub-Login: samuela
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

Looks like that change was made after I started work on this PR: https://github.com/NixOS/nixpkgs/commit/6a2a2d6503f450941bd471d9933e55c35e80625e. Should I make that same edit for `1.6.nix`?
