From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostwriter: 1.0.1 -> 2.0.0-rc3, build with newest libsForQt5
Date: Thu, 07 Jan 2021 10:24:26 +0000
Message-ID: <108474.c756027493@nixpkgs.nixlore.dev>
In-Reply-To: <108474@nixpkgs.nixlore.dev>
References: <108474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108474#issuecomment-756027493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108474` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- ghostwriter: log https://hastebin.com/raw/uhacajigex <https://hastebin.com/raw/uhacajigex>
```
  build flags: -j4 -l4 SHELL=/nix/store/4n2ah3plbfnfz14wrzmz1pkfw78y9kz4-bash-4.4-p23/bin/bash
  /nix/store/wb2m935kldwcn1nwqc3j1n1k5ncqbq71-qttools-5.12.9-dev/bin/lrelease -silent translations/ghostwriter_ar.ts -qm build/release/translations/ghostwriter_ar.qm
  /nix/store/wb2m935kldwcn1nwqc3j1n1k5ncqbq71-qttools-5.12.9-dev/bin/lrelease -silent translations/ghostwriter_ca.ts -qm build/release/translations/ghostwriter_ca.qm
  /nix/store/wb2m935kldwcn1nwqc3j1n1k5ncqbq71-qttools-5.12.9-dev/bin/lrelease -silent translations/ghostwriter_cs.ts -qm build/release/translations/ghostwriter_cs.qm
  /nix/store/wb2m935kldwcn1nwqc3j1n1k5ncqbq71-qttools-5.12.9-dev/bin/lrelease -silent translations/ghostwriter_de.ts -qm build/release/translations/ghostwriter_de.qm
  make: *** [Makefile:921: build/release/translations/ghostwriter_de.qm] Segmentation fault: 11
  make: *** Waiting for unfinished jobs....
  make: *** [Makefile:915: build/release/translations/ghostwriter_ca.qm] Segmentation fault: 11
  make: *** [Makefile:918: build/release/translations/ghostwriter_cs.qm] Segmentation fault: 11
  make: *** [Makefile:912: build/release/translations/ghostwriter_ar.qm] Segmentation fault: 1
```
Please mark it as broken on darwin or set the platforms to linux only if upstream does not support darwin.
