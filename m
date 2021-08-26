From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.qtconsole: 5.1.0 -> 5.1.1
Date: Thu, 26 Aug 2021 16:50:16 +0000
Message-ID: <134743.c906576403@nixpkgs.nixlore.dev>
In-Reply-To: <134743@nixpkgs.nixlore.dev>
References: <134743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134743#issuecomment-906576403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 134743` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.skein
- python39Packages.skein

  1 package failed to build and already failed to build on hydra master:

- cq-editor: log was empty

12 packages built:

- ihaskell
- inkcut
- inkscape-extensions.inkcut
- python38Packages.ansible-kernel
- python38Packages.jupyter
- python38Packages.qtconsole
- python38Packages.spyder
- python38Packages.vega
- python39Packages.ansible-kernel
- python39Packages.jupyter
- python39Packages.qtconsole
- python39Packages.vega

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ihaskell:

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;
