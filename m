From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:18:14 +0000
Message-ID: <238777.rc1237267978@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237009932@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237009932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237267978
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -384,6 +384,8 @@ in {
>  
>      v4l2loopback = callPackage ../os-specific/linux/v4l2loopback { };
>  
> +    esdm_es = callPackage ../os-specific/linux/esdm_es {};

Changed the name from esdm_es to esdm-es according to your feedback in commit: (https://github.com/NixOS/nixpkgs/pull/238777/commits/8be5b2fe775d868b1c853f97d5f2e744cd219380)
