From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 33.0 -> 33.1
Date: Thu, 28 Jan 2021 14:30:01 +0000
Message-ID: <111001.rc566137263@nixpkgs.nixlore.dev>
In-Reply-To: <111001.rc566126053@nixpkgs.nixlore.dev>
References: <111001@nixpkgs.nixlore.dev> <111001.rc566126053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111001#discussion_r566137263
X-GitHub-Login: markuskowa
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

I prefer the let pattern over a recursive set. What would be the motivation to change it?
