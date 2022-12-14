From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Wed, 14 Dec 2022 00:29:26 +0000
Message-ID: <171202.rc1047888033@nixpkgs.nixlore.dev>
In-Reply-To: <171202.rc1044569219@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev> <171202.rc1044569219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#discussion_r1047888033
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/coq/default.nix b/pkgs/applications/editors/jupyter-kernels/coq/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +let
> +  kernel = callPackage ./kernel.nix {};
> +
> +in
> +
> +rec {
> +  launcher = runCommand "coq-kernel-launcher" {
> +    inherit coq;

I swear I was told the opposite once in a previous review :)
