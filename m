From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: fix build
Date: Sun, 07 Nov 2021 17:23:42 +0000
Message-ID: <144855.rc744289958@nixpkgs.nixlore.dev>
In-Reply-To: <144855.rc744155492@nixpkgs.nixlore.dev>
References: <144855@nixpkgs.nixlore.dev> <144855.rc744155492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144855#discussion_r744289958
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/hpe-ltfs/default.nix b/pkgs/tools/backup/hpe-ltfs/default.nix
> @@ -13,10 +13,12 @@ stdenv.mkDerivation rec {
>  
>    sourceRoot = "source/ltfs";
>  
> +  patches = [ ./remove-sysctl.patch ];

done :heavy_check_mark:
