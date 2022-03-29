From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: 2021.07 -> 2022.01
Date: Tue, 29 Mar 2022 20:02:39 +0000
Message-ID: <166198.rc837863887@nixpkgs.nixlore.dev>
In-Reply-To: <166198.rc837809365@nixpkgs.nixlore.dev>
References: <166198@nixpkgs.nixlore.dev> <166198.rc837809365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166198#discussion_r837863887
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
> @@ -18,20 +18,26 @@
>  , gmp-static
>  , verilog
>  , asciidoctor
> -, tex }:
> +, tex
> +, which }:

Thanks, applied OOB while fixing the hydra eval failure.
