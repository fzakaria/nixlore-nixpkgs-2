From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.11.3 -> 0.17.0, move to buildGoModule
Date: Tue, 11 Aug 2020 18:02:16 +0000
Message-ID: <94827.c672144311@nixpkgs.nixlore.dev>
In-Reply-To: <94827@nixpkgs.nixlore.dev>
References: <94827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94827#issuecomment-672144311
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 94827` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:
- tilt
```
builder for '/nix/store/pcfclqyl3nkg8whyza25vfrdhbhrn8wj-tilt-0.17.0-go-modules.drv' failed with 
exit code 10; last 7 log lines:
  unpacking sources
  unpacking source archive /nix/store/lx772bf5cd1saqkn90nz7dnr2iqpzkx1-source
  source root is source
  patching sources
  configuring
  building
  vendor folder exists, please set 'vendorSha256=null;' or 'deleteVendor=true;' in your expression
cannot build derivation '/nix/store/is6zizif0xsq8nklsqgiqdfvm2c6j14y-tilt-0.17.0.drv': 1 dependencies couldn't be built

```
