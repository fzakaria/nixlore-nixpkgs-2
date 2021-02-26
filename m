From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zs-apc-spdu-ctl: init at 0.0.2
Date: Fri, 26 Feb 2021 19:13:03 +0000
Message-ID: <114283.c786840941@nixpkgs.nixlore.dev>
In-Reply-To: <114283@nixpkgs.nixlore.dev>
References: <114283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114283#issuecomment-786840941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114283` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- libowlevelzs: plain log <https://termbin.com/91nt>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/fe0c1ed7a039fc6dbe392b8cc20c0d11/raw/index.html>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libowlevelzs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'cstdint' doesn't match anything in file 'src/hash.hpp'
```
Please check the offending substituteInPlace for typos or changes in source.
notice: no-build-output
‘libowlevelzs’ has not yet been built. Checks that rely on the presence of build logs are skipped.
