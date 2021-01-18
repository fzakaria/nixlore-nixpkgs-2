From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger2beancount: 2.1 -> 2.5
Date: Mon, 18 Jan 2021 17:48:17 +0000
Message-ID: <103439.c762392873@nixpkgs.nixlore.dev>
In-Reply-To: <103439@nixpkgs.nixlore.dev>
References: <103439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103439#issuecomment-762392873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 103439` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- ledger2beancount: log was empty
```
builder for '/nix/store/rb1w04611f214j00khm7g7riifx18nwf-perl5.32.0-Safe-Hole-0.14.drv' failed with exit code 255; last 10 log lines:                                                         no configure script, doing nothing
  building
  ld: unknown option: -mmacosx-version-min=10.12
  Warning: ExtUtils::CBuilder not installed or no compiler detected
  Proceeding with configuration, but compilation may fail during Build

  Created MYMETA.yml and MYMETA.json
  Creating new 'Build' script for 'Safe-Hole' version '0.14'
  Building Safe-Hole
  Error: no compiler detected to compile 'lib/Safe/Hole.c'.  Aborting
```
