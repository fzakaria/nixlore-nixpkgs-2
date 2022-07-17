From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taxi: add tests and remove application/backends
Date: Sun, 17 Jul 2022 22:09:27 +0000
Message-ID: <181889.rc922901662@nixpkgs.nixlore.dev>
In-Reply-To: <181889.rc922897331@nixpkgs.nixlore.dev>
References: <181889@nixpkgs.nixlore.dev> <181889.rc922897331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181889#discussion_r922901662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29109,8 +29109,6 @@ with pkgs;
>  
>    taxi = callPackage ../applications/networking/ftp/taxi { };
>  
> -  taxi-cli = with python3Packages; toPythonApplication taxi;

Projects that have flakes are nice but it is not that easy to track only releases with flakes. Also having a flake does not exclude a project from inclusion in nixpkgs.

> increase the maintenance complexity of this package.

I don't think so that will happen. Also requiring people to use an extra flake when we already have the package is very inconvenient.
