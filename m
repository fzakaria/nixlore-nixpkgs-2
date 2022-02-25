From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opsdroid: 0.24.1 -> 0.25.0
Date: Fri, 25 Feb 2022 13:36:59 +0000
Message-ID: <149015.c1050860531@nixpkgs.nixlore.dev>
In-Reply-To: <149015@nixpkgs.nixlore.dev>
References: <149015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149015#issuecomment-1050860531
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a hash mismatch when running `nixpkgs-review`

```session
$ nix-prefetch-url --type sha256 --unpack https://github.com/opsdroid/opsdroid/archive/refs/tags/v0.25.0.tar.gz
unpacking...
[1.2 MiB DL]
path is '/nix/store/3y6kjb2zm50z1vmh2w7aib8d29p14s3f-v0.25.0.tar.gz'
0f32jf2rds9543akysxinf3hsgzr0w880xwcrcm1r2r0nhp8b8s5
```

Upstream probably retagged v0.25.0 between last December and now.
