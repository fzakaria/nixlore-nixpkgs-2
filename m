From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 31.2 -> 33.0
Date: Fri, 01 Jan 2021 19:31:05 +0000
Message-ID: <108114.rc550798819@nixpkgs.nixlore.dev>
In-Reply-To: <108114.rc550792884@nixpkgs.nixlore.dev>
References: <108114@nixpkgs.nixlore.dev> <108114.rc550792884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108114#discussion_r550798819
X-GitHub-Login: markuskowa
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

What would be the advantage of converting it to rec?
