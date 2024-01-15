From: "Biepa" <Biepa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gramps: 5.1.4 -> 5.1.6
Date: Mon, 15 Jan 2024 07:14:42 +0000
Message-ID: <250953.c1891445956@nixpkgs.nixlore.dev>
In-Reply-To: <250953@nixpkgs.nixlore.dev>
References: <250953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250953#issuecomment-1891445956
X-GitHub-Login: Biepa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I manually downloaded the nix file
> 
> Are you using just this one file? Looking at [the source that calls this file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L32184-L32186), you will see that it passes arguments like `pythonPackages = python3Packages`. Since pythonPackages still refers to Python2, you need to replace it with Python3. Then, you might want to use something like overlay to replace the package, like [this](https://nixos.wiki/wiki/Flakes#Importing_packages_from_multiple_channels).

That worked. Thanks a lot.
