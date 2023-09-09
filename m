From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xandikos: 0.2.8 -> 0.2.10
Date: Sat, 09 Sep 2023 19:05:13 +0000
Message-ID: <253612.rc1320631293@nixpkgs.nixlore.dev>
In-Reply-To: <253612@nixpkgs.nixlore.dev>
References: <253612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253612#discussion_r1320631293
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25742,7 +25742,7 @@ with pkgs;
>  
>    x265 = callPackage ../development/libraries/x265 { };
>  
> -  xandikos = callPackage ../servers/xandikos { };
> +  xandikos = python3.pkgs.callPackage ../servers/xandikos { };

`callPackage` should be kept for [RFC 140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md).
