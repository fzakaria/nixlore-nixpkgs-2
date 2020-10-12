From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.0rc5 -> 11.0.0, enable on Darwin
Date: Mon, 12 Oct 2020 16:08:28 +0000
Message-ID: <99984.rc503395906@nixpkgs.nixlore.dev>
In-Reply-To: <99984.rc503267595@nixpkgs.nixlore.dev>
References: <99984@nixpkgs.nixlore.dev> <99984.rc503267595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99984#discussion_r503395906
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
> @@ -6,16 +6,16 @@
>  
>  let
>    release_version = "11.0.0";
> -  candidate = "rc5";
> +  candidate = "";

Done in e35baae.
