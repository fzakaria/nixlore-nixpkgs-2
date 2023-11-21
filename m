From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Tue, 21 Nov 2023 23:55:07 +0000
Message-ID: <171202.rc1401345343@nixpkgs.nixlore.dev>
In-Reply-To: <171202.rc1397980233@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev> <171202.rc1397980233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#discussion_r1401345343
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/coq/default.nix b/pkgs/applications/editors/jupyter-kernels/coq/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, coq
> +, imagemagick
> +, python3
> +}:
> +
> +# Jupyter console:
> +# nix run --impure --expr 'with import <nixpkgs> {}; jupyter-console.withSingleKernel coq-kernel.definition'
> +

As long as you have it on your roadmap I am satisfied. I am sad that we dont have a jupyter entry here https://nixos.org/manual/nixpkgs/unstable/#chap-language-support and I want to love jupyterWith/jupyEnv but even though I contributed to it, in the end it's a tweag project with too much uncertainty as the jupyterWith -> jupyenv showed, with stagning PRs.

Let not perfect be the enemy of good and keep contributors happy. I'll merge.
