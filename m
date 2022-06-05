From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smlnj: 110.95 -> 110.99.2
Date: Sun, 05 Jun 2022 16:16:47 +0000
Message-ID: <175304.r996019804@nixpkgs.nixlore.dev>
In-Reply-To: <175304@nixpkgs.nixlore.dev>
References: <175304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175304#pullrequestreview-996019804
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to build
```
       > ./config/install.sh: Using shell /bin/sh.
       > ./config/install.sh: SML root is /build.
       > ./config/install.sh: Installation directory is /build.
       > ./config/install.sh: Installing version 110.99.2.
       > ./config/install.sh: URL of source archive is file://build.
       > ./config/install.sh: installing /build/bin/.arch-n-opsys
       > /build/bin/.arch-n-opsys: line 25: uname: not found
       > ./config/install.sh: !!! Script /build/bin/.arch-n-opsys fails on this machine.
       > ./config/install.sh: !!! You must patch /build/bin/.arch-n-opsys by hand and repeat the installation.
```
