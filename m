From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 34.0 -> 35.0
Date: Sat, 22 May 2021 22:53:51 +0000
Message-ID: <123675.rc637459605@nixpkgs.nixlore.dev>
In-Reply-To: <123675.rc637403026@nixpkgs.nixlore.dev>
References: <123675@nixpkgs.nixlore.dev> <123675.rc637403026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123675#discussion_r637459605
X-GitHub-Login: jonringer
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

@danieldk 

Agreed, or at least we adopt a formatter which is opinionated on the matter. Unless something is actively detrimental, I don't think we need to contest two ways to arrive the same destination.
