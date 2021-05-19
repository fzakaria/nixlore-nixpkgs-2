From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libAfterImage: unvendor dependencies
Date: Wed, 19 May 2021 09:12:14 +0000
Message-ID: <123638.c843909634@nixpkgs.nixlore.dev>
In-Reply-To: <123638@nixpkgs.nixlore.dev>
References: <123638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123638#issuecomment-843909634
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123638` at aec53db2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages skipped due to time constraints:

- hepmc3
- python38Packages.hepmc3
- python39Packages.hepmc3
- root
- yoda-with-root

  2 packages built successfully:

- libAfterImage
- tests.trivial

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libAfterImage/default.nix:73:5:
```
   |
73 |     license = licenses.lgpl21;
   |     ^
```
