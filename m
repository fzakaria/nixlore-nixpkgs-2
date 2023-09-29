From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmlive: 5.3.0 -> 5.3.1
Date: Fri, 29 Sep 2023 13:08:46 +0000
Message-ID: <258025.rc1341343995@nixpkgs.nixlore.dev>
In-Reply-To: <258025.patch.e1b71e0d52ae@nixpkgs.nixlore.dev>
References: <258025@nixpkgs.nixlore.dev> <258025.patch.e1b71e0d52ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258025#discussion_r1341343995
X-GitHub-Login: NickCao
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

The version number is not bumped upstream: https://github.com/THMonster/dmlive/blob/0a07fd1b831bc9e9d34e474284430297b63446c7/Cargo.toml#L3
