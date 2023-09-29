From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmlive: 5.3.0 -> 5.3.1
Date: Fri, 29 Sep 2023 13:16:46 +0000
Message-ID: <258025.rc1341352498@nixpkgs.nixlore.dev>
In-Reply-To: <258025.rc1341343995@nixpkgs.nixlore.dev>
References: <258025@nixpkgs.nixlore.dev> <258025.rc1341343995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258025#discussion_r1341352498
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dmlive/default.nix b/pkgs/applications/video/dmlive/default.nix
> @@ -13,16 +13,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "dmlive";
> -  version = "5.3.0";
> +  version = "5.3.1";

It seems to be an upstream mistake since the version of dmlive and [revda](https://github.com/THMonster/Revda) used to be the same.

That said, I am ok with keeping dmlive version unchanged.

WDYT?
