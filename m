From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 31.2 -> 33.0
Date: Fri, 01 Jan 2021 18:24:01 +0000
Message-ID: <108114.rc550792884@nixpkgs.nixlore.dev>
In-Reply-To: <108114.patch.b5be160c1d2a@nixpkgs.nixlore.dev>
References: <108114@nixpkgs.nixlore.dev> <108114.patch.b5be160c1d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108114#discussion_r550792884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
> @@ -4,7 +4,7 @@
>  } :
>  
>  let
> -  version = "31.2";
> +  version = "33.0";

Can we remove this let and convert it to rec?
