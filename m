From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris2Packages.withPackages
Date: Sat, 31 Aug 2024 19:49:06 +0000
Message-ID: <119175.c2323027765@nixpkgs.nixlore.dev>
In-Reply-To: <119175@nixpkgs.nixlore.dev>
References: <119175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119175#issuecomment-2323027765
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the need for `idris2.withPackages` is fulfilled by the `idris2Packages.buildIdris` function we now have. We can reopen this ticket and I am happy to think on it more if that's not the case. One small difference is that `idris2Packages.buildIdris` requires an `ipkg` file, but creating a simple `ipkg` file is a low barrier, even just for a directory where you are experimenting with something. The `buildIdris` function puts any number of packages into Idris2's package path at build time and it offers a shell hook that adds those packages to the package path as well for development purposes.
