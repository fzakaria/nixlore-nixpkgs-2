From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Fri, 29 Sep 2023 06:33:24 +0000
Message-ID: <218441.rc1340948342@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1334867837@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1334867837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1340948342
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25062,6 +25062,8 @@ with pkgs;
>  
>    unixODBCDrivers = recurseIntoAttrs (callPackages ../development/libraries/unixODBCDrivers { });
>  
> +  unl0kr = callPackage ../tools/misc/unl0kr { };

Done, thanks!
