From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbconvert: add missing dependency
Date: Wed, 17 Jun 2020 16:06:49 +0000
Message-ID: <90629.c645467785@nixpkgs.nixlore.dev>
In-Reply-To: <90629@nixpkgs.nixlore.dev>
References: <90629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90629#issuecomment-645467785
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting though that somehow the dependency is passed through via other dependencies for Linux but not Darwin.

Yeah, also interesting that `pkgs.python.bleach` seems to build fine on its own, but not as a dependency. The following is successful for me:
```
$ nix-env -f . -iA pkgs.python3Packages.bleach
```
EDIT: answered here: https://github.com/NixOS/nixpkgs/pull/90678#issuecomment-645510248
