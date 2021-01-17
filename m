From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: add impure-cmds
Date: Sun, 17 Jan 2021 13:36:54 +0000
Message-ID: <109626.c761813955@nixpkgs.nixlore.dev>
In-Reply-To: <109626@nixpkgs.nixlore.dev>
References: <109626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109626#issuecomment-761813955
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109626` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- interlock
- passExtensions.pass-tomb

  2 packages failed to build and are new build failures:

- darwin.ditto: log was empty
- darwin.sudo: log was empty

derivation '/nix/store/s7nlycb2cf17dgw9w2rc5gzbh27jxx89-ditto-impure-darwin.drv' requested impure path '/usr/bin/ditto', but it was not in allowed-impure-host-deps
