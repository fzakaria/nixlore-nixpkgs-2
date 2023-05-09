From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.prisma: 4.13.0 -> 4.14.0
Date: Tue, 09 May 2023 17:05:45 +0000
Message-ID: <230907.c1540550579@nixpkgs.nixlore.dev>
In-Reply-To: <230907@nixpkgs.nixlore.dev>
References: <230907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230907#issuecomment-1540550579
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with

```
$ nix-build -A prisma-engines
these 2 derivations will be built:
  /nix/store/bgwr6zg25zkw07snv6y7kcqz2h62y6hq-cargo-vendor-dir.drv
  /nix/store/61ll5l2rmfdza4y3j8lkv7j57qp56zr0-prisma-engines-4.14.0.drv
building '/nix/store/bgwr6zg25zkw07snv6y7kcqz2h62y6hq-cargo-vendor-dir.drv'...
ln: failed to create symbolic link '/nix/store/znx0290kmg426yh2dds0nb3x7c092caq-cargo-vendor-dir/tokio-postgres-0.7.7/hn1bacbpgc4a7sk5jcb46aaifa76f335-tokio-postgres-0.7.7': Permission denied
error: builder for '/nix/store/bgwr6zg25zkw07snv6y7kcqz2h62y6hq-cargo-vendor-dir.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/znx0290kmg426yh2dds0nb3x7c092caq-cargo-vendor-dir/tokio-postgres-0.7.7/hn1bacbpgc4a7sk5jcb46aaifa76f335-tokio-postgres-0.7.7': Permission denied
       For full logs, run 'nix log /nix/store/bgwr6zg25zkw07snv6y7kcqz2h62y6hq-cargo-vendor-dir.drv'.
error: 1 dependencies of derivation '/nix/store/61ll5l2rmfdza4y3j8lkv7j57qp56zr0-prisma-engines-4.14.0.drv' failed to build
```
