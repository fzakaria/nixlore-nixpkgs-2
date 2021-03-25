From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use stdenvNoCC when not building
Date: Thu, 25 Mar 2021 01:15:07 +0000
Message-ID: <117451.c806286830@nixpkgs.nixlore.dev>
In-Reply-To: <117451@nixpkgs.nixlore.dev>
References: <117451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117451#issuecomment-806286830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A blas
these derivations will be built:
  /nix/store/7s7q395a8zlga6ln7b57yrgy6bs32ksd-blas-3.drv
error: error: builder for '/nix/store/7s7q395a8zlga6ln7b57yrgy6bs32ksd-blas-3.drv' failed with exit code 127;
       last 4 log lines:
       > unpacking sources
       > patching sources
       > installing
       > /nix/store/257gr6liaypg83n9cn0lq53vxh6hb27c-stdenv-linux/setup: line 1318: -an: command not found
       For full logs, run 'nix log /nix/store/7s7q395a8zlga6ln7b57yrgy6bs32ksd-blas-3.drv'
```
