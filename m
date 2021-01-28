From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 33.0 -> 33.1
Date: Thu, 28 Jan 2021 23:29:34 +0000
Message-ID: <111001.rc566477889@nixpkgs.nixlore.dev>
In-Reply-To: <111001.rc566126053@nixpkgs.nixlore.dev>
References: <111001@nixpkgs.nixlore.dev> <111001.rc566126053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111001#discussion_r566477889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
> @@ -4,7 +4,7 @@
>  } :
>  
>  let
> -  version = "33.0";
> +  version = "33.1";

I don't think that there is any reason to prefer let in here. It adds 2 more lines than necessary and you can just declare the version in the derivation with a little rec instead of adding a let in where you write version two times.
