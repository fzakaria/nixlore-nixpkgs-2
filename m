From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webssh: init at 1.5.3
Date: Tue, 18 May 2021 09:06:49 +0000
Message-ID: <122559.rc634190253@nixpkgs.nixlore.dev>
In-Reply-To: <122559.rc633976247@nixpkgs.nixlore.dev>
References: <122559@nixpkgs.nixlore.dev> <122559.rc633976247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122559#discussion_r634190253
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8647,6 +8647,8 @@ in {
>  
>    websockify = callPackage ../development/python-modules/websockify { };
>  
> +  webssh = callPackage ../development/python-modules/webssh { };

Fixed, and also disabled the package for Python 2, as the tests will fail with that version (which would have been why [I had them disabled them](https://github.com/NixOS/nixpkgs/pull/122559#discussion_r630021395) when I wrote this package originally).
