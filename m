From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Thu, 11 Mar 2021 11:48:22 +0000
Message-ID: <106599.c796679615@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-796679615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 106599` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

9 packages marked as broken and skipped:

- gnuradio
- gnuradio3_7
- gnuradio3_7Minimal
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.rds
- rtl_433
- welle-io

  3 packages failed to build and already failed to build on hydra master:

- gnuradioMinimal: log was empty
- gnuradioPackages.gnuradio: log was empty
- gnuradioPackages.rds: log was empty

  1 package failed to build and are new build failure:

- uhd: plain log <https://termbin.com/t6lw>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/42e4e2a0195721b080221aedf4758dcc/raw/index.html>

1 package built:

- uhd3_5

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gnuradioPackages.gnuradio:

warning: EvalError
Cannot evaluate attribute ‘gnuradioPackages.gnuradio’ in ‘/nix/store/4npw4zzb4msr75rfbrjb4rc37jqvwnhp-nixpkgs’.

gnuradioPackages.rds:

warning: EvalError
Cannot evaluate attribute ‘gnuradioPackages.rds’ in ‘/nix/store/4npw4zzb4msr75rfbrjb4rc37jqvwnhp-nixpkgs’.

uhd:

warning: EvalError
Cannot evaluate attribute ‘uhd’ in ‘/nix/store/4npw4zzb4msr75rfbrjb4rc37jqvwnhp-nixpkgs’.
