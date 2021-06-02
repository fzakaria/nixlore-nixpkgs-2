From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Wed, 02 Jun 2021 09:11:50 +0000
Message-ID: <123401.c852855999@nixpkgs.nixlore.dev>
In-Reply-To: <123401@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#issuecomment-852855999
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changes:
* There is now a `packageAliases` set, which means one additional indirection for some attributes, but also ensures that all the version information (that needs to change) is contained in `linux-kernels.nix`. Also I think that it does capture what we are actually doing here.
* The libre kernels are now incorporated into the package set
* `linuxPackagesFor` is now just `packagesFor` in `linuxKernel` (still accessible under `pkgs.linuxPackagesFor` though)
