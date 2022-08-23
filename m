From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Tue, 23 Aug 2022 22:34:19 +0000
Message-ID: <183051.rc953163358@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc950504722@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc950504722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r953163358
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -48,9 +51,10 @@ let
>    inherit (cudaPackages) cudatoolkit cudnn nccl;
>  
>    pname = "jaxlib";
> -  version = "0.3.0";
> +  version = "0.3.15";
>  
>    meta = with lib; {
> +    broken = stdenv.isDarwin;

Fixed by rebase
