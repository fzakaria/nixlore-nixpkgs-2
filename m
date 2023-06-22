From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 22 Jun 2023 07:23:28 +0000
Message-ID: <238777.rc1238111323@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237009719@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237009719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1238111323
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40960,4 +40960,6 @@ with pkgs;
>    reindeer = callPackage ../development/tools/reindeer { };
>  
>    charasay = callPackage ../tools/misc/charasay { };
> +
> +  esdm = callPackage ../os-specific/linux/esdm { };

It is now sorted into the section os-specific (commit: https://github.com/NixOS/nixpkgs/pull/238777/commits/ec3b206594b031a35464a40a416f6fc1e7b42a61)
