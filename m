From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: prepare tests for formatters
Date: Thu, 21 Apr 2022 17:17:28 +0000
Message-ID: <161703.c1105488093@nixpkgs.nixlore.dev>
In-Reply-To: <161703@nixpkgs.nixlore.dev>
References: <161703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161703#issuecomment-1105488093
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus Thank you for testing it

Any idea why it fails in your case and not in mine? I'm running it like this:

```sh
[kamadorueda@nixos:/data/nixpkgs]$ nix-build ./nixos/tests/systemd-networkd-vrf.nix
/nix/store/7nxhj7lkan993ps1fmzs2j0n4mggykmx-vm-test-run-systemd-networkd-vrf
```

I'm gonna rebase the PR to see if that solves the problem in your case
