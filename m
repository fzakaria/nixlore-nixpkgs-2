From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: don't use iptables-nftables
Date: Tue, 19 Jan 2021 13:00:38 +0000
Message-ID: <109722.c762825240@nixpkgs.nixlore.dev>
In-Reply-To: <109722@nixpkgs.nixlore.dev>
References: <109722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109722#issuecomment-762825240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109722` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- libvirt

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libvirt:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'ON_BOOT=start' doesn't match anything in file '/nix/store/k2blycijdng2sby85na404s2faaha6j6-libvirt-6.8.0/libexec/libvirt-guests.sh'
substituteStream(): WARNING: pattern 'ON_SHUTDOWN=suspend' doesn't match anything in file '/nix/store/k2blycijdng2sby85na404s2faaha6j6-libvirt-6.8.0/libexec/libvirt-guests.sh'
```
Please check the offending substituteInPlace for typos or changes in source.
