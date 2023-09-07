From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: Bundle all *.o files from libc
Date: Thu, 07 Sep 2023 01:42:18 +0000
Message-ID: <253760.c1709340147@nixpkgs.nixlore.dev>
In-Reply-To: <253760@nixpkgs.nixlore.dev>
References: <253760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253760#issuecomment-1709340147
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build seems to work
```
$ nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix
/nix/store/zv4jy75p366wc1x9qrb7hgn43n4b0qbw-binutils-2.40
/nix/store/05bivb1i136v52x76azidjnnrpvw21c7-gcc-12.3.0
/nix/store/x8jgdyfjjcc0yskdcq1xf9h4hsy9qnb8-bootstrap-tools
/nix/store/681zsgx3l6kzvvl5fw7n4j2y1rg3cs5k-stdenv-bootstrap-tools
/nix/store/h2q9bjns3xkdn58jnp59y6a5g8zg99bp-busybox-1.36.1
/nix/store/7fi3fimhrbq38kgnxn5jgh6wv0zk9yc2-coreutils-9.3
/nix/store/8smqhxykil8c1a5rxwnhrczn4v1wf83h-stdenv-bootstrap-tools
/nix/store/agyhffawfg61zyq2sp09s2zvci4w8hr9-gnutar-1.35
/nix/store/dpc0pi887saag12pb8754w6wal8wgsk7-test-bootstrap-tools
```
