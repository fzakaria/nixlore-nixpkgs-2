From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broot: 1.1.10 -> 1.2.0
Date: Thu, 21 Jan 2021 15:35:25 +0000
Message-ID: <110301.c764727124@nixpkgs.nixlore.dev>
In-Reply-To: <110301@nixpkgs.nixlore.dev>
References: <110301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110301#issuecomment-764727124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110301` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- broot

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

broot:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern '"/bin/' doesn't match anything in file 'src/verb/builtin.rs'
```
Please check the offending substituteInPlace for typos or changes in source.
