From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: 1.8.1 -> 1.9.0
Date: Mon, 30 Nov 2020 00:57:56 +0000
Message-ID: <105377.c735490254@nixpkgs.nixlore.dev>
In-Reply-To: <105377@nixpkgs.nixlore.dev>
References: <105377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105377#issuecomment-735490254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- cntk

Already broken on master:

```
Invalid openblas directory /nix/store/fl9d5425p24capww1f0z6h4mkxdxj8p1-openblas-0.3.12
builder for '/nix/store/jwrq3c1vw3cip8ns2qvdsb99lnywd8br-CNTK-2.7.drv' failed with exit code 1
error: build of '/nix/store/jwrq3c1vw3cip8ns2qvdsb99lnywd8br-CNTK-2.7.drv' failed
```

- openmolcas

source hash mismatch on master

- python27Packages.cntk

- python37Packages.datashader
- python38Packages.datashader

Tests fail on master.

Still please do not self merge without nixpkgs-review to make sure you are not introducing regressions.
