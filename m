From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Wed, 07 Oct 2020 22:20:41 +0000
Message-ID: <92708.c705223946@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-705223946
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to `nixpkgs-review` this on macos 10.14 gets me

```
building '/nix/store/zq5p1l5kyg3ywk7wkznnfbx2zccgvksp-freeimage-svn-r1859-FreeImage-trunk.zip.drv'...
hash mismatch in fixed-output derivation '/nix/store/jcjwmyzrx00mr160phap1lx08pkikh1k-freeimage-svn-r1859-FreeImage-trunk.zip':
  wanted: sha256:0v1fncgyylqibhp1ah9h0z3g4hcjp553p7n6k5nngvwh9rv60br0
  got:    sha256:1hvp2n7vrqvb3qpm2csrl3x5y3j2bsha4dy8cb2hyb5g6lrrqk14
```
