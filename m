From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.debugpy
Date: Mon, 28 Aug 2023 21:43:33 +0000
Message-ID: <251045.c1696464910@nixpkgs.nixlore.dev>
In-Reply-To: <251045@nixpkgs.nixlore.dev>
References: <251045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251045#issuecomment-1696464910
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how you tested, but after a `nix flake update` (pulling `master` branch), I fail to build this same package.
Now with the newer hash: `cddebdb60de376c1bdb7a4e6ee3d98355453fe56'`
```
# Just in case you don't test the same way I report, here's a `nix build` that fails on this package...
nix build github:nixos/nixpkgs/cddebdb60de376c1bdb7a4e6ee3d98355453fe56#python310Packages.debugpy
```

I vote for this issue to be marked as "prematurely-closed", and thus re-opened.
