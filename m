From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Sat, 23 Oct 2021 18:39:05 +0000
Message-ID: <142602.c950195003@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-950195003
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, with `  strictDeps = false;` in pango/default.nix `nix build ".#pkgsCross.aarch64-multiplatform.pango"` fails with 
```
pango-aarch64-unknown-linux-gnu> /nix/store/v63md8fjcf0cslrnfgxzp1fc1qfdaaxr-aarch64-unknown-linux-gnu-binutils-2.35.2/bin/aarch64-unknown-linux-gnu-ld: /nix/store/vrb86j51yj8rkmk4q882pxr123w048sk-glib-2.70.0/lib/libglib-2.0.so: error adding symbols: file in wrong format
```
