From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix is incomplete
Date: Tue, 29 Dec 2020 21:32:49 +0000
Message-ID: <106415.c752249070@nixpkgs.nixlore.dev>
In-Reply-To: <106415@nixpkgs.nixlore.dev>
References: <106415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106415#issuecomment-752249070
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get that error, but do get a different one. Can you try https://github.com/NixOS/nixpkgs/pull/107909 ?

or:

```
$ nix build github:matthewbauer/nixpkgs\?ref=nix-cross2#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.nixUnstable
```
