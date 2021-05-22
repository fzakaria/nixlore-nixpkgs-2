From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 34.0 -> 35.0
Date: Sat, 22 May 2021 14:27:15 +0000
Message-ID: <123675.rc637410378@nixpkgs.nixlore.dev>
In-Reply-To: <123675.rc637403026@nixpkgs.nixlore.dev>
References: <123675@nixpkgs.nixlore.dev> <123675.rc637403026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123675#discussion_r637410378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
> @@ -3,7 +3,7 @@
>  } :
>  
>  let
> -  version = "34.0";
> +  version = "35.0";
>  
>  in stdenv.mkDerivation {
>    pname = "rdma-core";

If you take at the examples on the website they are of a different nature and not really comparable to this case. src is a fixed output derivation and will not change when you just change version. Also this is the default template for new packages.

I happy to remind people to modernize their expressions even if it is extra work but if you insist.
