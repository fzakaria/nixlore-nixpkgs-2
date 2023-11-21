From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Tue, 21 Nov 2023 23:51:17 +0000
Message-ID: <171202.rc1401343314@nixpkgs.nixlore.dev>
In-Reply-To: <171202.rc1397979118@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev> <171202.rc1397979118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#discussion_r1401343314
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/coq/default.nix b/pkgs/applications/editors/jupyter-kernels/coq/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, stdenv
> +, callPackage
> +, runCommand
> +, makeWrapper
> +, coq
> +, imagemagick
> +, python3
> +}:

Fair enough. I kinda like to have them all in a subfolder too.
