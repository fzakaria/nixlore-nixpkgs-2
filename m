From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-04-06T23-11-00Z -> 2021-04-22T15-44-28Z
Date: Sat, 24 Apr 2021 01:23:08 +0000
Message-ID: <120437.rc619560458@nixpkgs.nixlore.dev>
In-Reply-To: <120437.patch.768a94035ff3@nixpkgs.nixlore.dev>
References: <120437@nixpkgs.nixlore.dev> <120437.patch.768a94035ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120437#discussion_r619560458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    sha256 = "sha256-gwf6qA63EFxGQxk8DiAiqLpIYVhVQDQYPffLNP5JfVw=";
> +    sha256 = "147a4vgf2hdpbndska443axzvxx56bmc0011m3cq4ca1vm783k8q";
>    };
>  
> -  vendorSha256 = "sha256-VeYc+UtocpeNSV+0MocZj/83X/SMMv5PX2cPIPBV/sk=";
> +  vendorSha256 = "0qj1zab97q8s5gy7a304wqi832y8m083cnk8hllz8lz9yjcw6q92";
>  
>    doCheck = false;

Can you rename patchPhase into postPatch?
