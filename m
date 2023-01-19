From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Thu, 19 Jan 2023 11:01:58 +0000
Message-ID: <204303.c1396793421@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1396793421
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `callPackagesWithExtraSet` how would `pkgs.python310Packages.zstd` specify that it does not need itself but `pkgs.zstd`?

the bracket part of `callPackage ./blah { }` would still function normally so you would just inherit from `__splicedPackages`
