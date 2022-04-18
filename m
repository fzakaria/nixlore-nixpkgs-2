From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlibWithCuda` build failure on x86_64-linux as of `891d0226`
Date: Mon, 18 Apr 2022 18:48:28 +0000
Message-ID: <169148.c1101654265@nixpkgs.nixlore.dev>
In-Reply-To: <169148@nixpkgs.nixlore.dev>
References: <169148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169148#issuecomment-1101654265
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unpinning jax from the old cudaPackages and bumping the new cuda packages to gcc11 I get no more missing symbols, but I fail with:

```
/nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/stdlib.h(797): error: attribute "__malloc__" does not take arguments
```
