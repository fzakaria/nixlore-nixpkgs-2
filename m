From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Sun, 27 Jun 2021 15:03:38 +0000
Message-ID: <128145.rc659334891@nixpkgs.nixlore.dev>
In-Reply-To: <128145.rc659191551@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.rc659191551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r659334891
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9030,6 +9038,10 @@ in {
>  
>    weasyprint = callPackage ../development/python-modules/weasyprint { };
>  
> +  webargs = callPackage ../development/python-modules/webargs { };
> +
> +  webargs5 = callPackage ../development/python-modules/webargs/5.nix { };

It's not about a different python
