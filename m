From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.trustme: Fix enabled tests on darwin
Date: Wed, 16 Nov 2022 23:18:55 +0000
Message-ID: <200717.rc1024601501@nixpkgs.nixlore.dev>
In-Reply-To: <200717.rc1023302798@nixpkgs.nixlore.dev>
References: <200717@nixpkgs.nixlore.dev> <200717.rc1023302798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200717#discussion_r1024601501
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trustme/default.nix b/pkgs/development/python-modules/trustme/default.nix
> @@ -11,6 +11,11 @@
>  , idna
>  }:
>  
> +let
> +  isAarch64Darwin = stdenv.isDarwin && stdenv.isAarch64;
> +
> +in
> +

(Length was less of a concern than triplication.)
