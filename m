From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 34.0 -> 35.0
Date: Sat, 22 May 2021 13:53:54 +0000
Message-ID: <123675.rc637406843@nixpkgs.nixlore.dev>
In-Reply-To: <123675.rc637403026@nixpkgs.nixlore.dev>
References: <123675@nixpkgs.nixlore.dev> <123675.rc637403026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123675#discussion_r637406843
X-GitHub-Login: markuskowa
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

I don't see how this contributes to cleanup as it does not change the readability of the derivation. In fact one could argue that the use of `rec` is an anti-pattern: https://nix.dev/anti-patterns. If it does anything, requesting such changes creates unnecessary work.
