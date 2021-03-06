From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_mptcp_95: 0.95 -> 0.95.1
Date: Sat, 06 Mar 2021 04:00:42 +0000
Message-ID: <115178.c791862135@nixpkgs.nixlore.dev>
In-Reply-To: <115178@nixpkgs.nixlore.dev>
References: <115178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115178#issuecomment-791862135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115178` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- linux_mptcp (linux_mptcp_95)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

linux_mptcp:

build log of '/nix/store/dq31gr5lfcwnc2iri9npx2qh42bm9r4c-linux-4.19.126-mptcp_v0.95.1' is not available
error: --- Error --- nix
build log of '/nix/store/dq31gr5lfcwnc2iri9npx2qh42bm9r4c-linux-4.19.126-mptcp_v0.95.1' is not available
When evaluating attribute ‘linux_mptcp’:
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/kernel/manual-config.nix:288:9:
```
    |
288 |         license = lib.licenses.gpl2;
    |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
