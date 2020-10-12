From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mark failing to build packages in 20.09 as broken
Date: Mon, 12 Oct 2020 00:27:38 +0000
Message-ID: <100111.c706794521@nixpkgs.nixlore.dev>
In-Reply-To: <100111@nixpkgs.nixlore.dev>
References: <100111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100111#issuecomment-706794521
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will it be possible to ping the maintainers of the respective packages?

I would also say that the appropriate time to fix a package was during ZHF.

That being said, fixes are always welcome.

Packages that fail to build can be found by maintainer by running:
```
$ nix build -f ./maintainers/scripts/build.nix --argstr maintainer <name>
```
example:
```
$ nix build -f ./maintainers/scripts/build.nix --argstr maintainer jonringer
[128 copied (706.5 MiB), 26.1 MiB DL]
```
