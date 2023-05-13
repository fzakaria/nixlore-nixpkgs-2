From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Sat, 13 May 2023 07:26:10 +0000
Message-ID: <229475.c1546584928@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-1546584928
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please **NOT** add 5000 lines of generated packages.json locks per node package?
https://github.com/NixOS/nixpkgs/pull/231615/files
Otherwise we would end up with ~19.1M lines of code just for 408 nodes packages. We currently have 2.8M lines of code in nixpkgs. This would significantly multiply the size of nixpkgs. I am strongly against that and would like to kindly ask for a different solution that does not bump the nixpkgs tarball to 100MB and also make it no longer possible to run nixpkgs-review on an average laptop (because of memory consumption)
