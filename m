From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 34.0 -> 35.0
Date: Sat, 22 May 2021 13:37:47 +0000
Message-ID: <123675.rc637405157@nixpkgs.nixlore.dev>
In-Reply-To: <123675.rc637403026@nixpkgs.nixlore.dev>
References: <123675@nixpkgs.nixlore.dev> <123675.rc637403026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123675#discussion_r637405157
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

Cleanup. Just because something works does not mean it looks nice and fits the current style how packages are done.
