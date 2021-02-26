From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 3002.2 -> 3002.5
Date: Fri, 26 Feb 2021 19:15:11 +0000
Message-ID: <114461.c786841962@nixpkgs.nixlore.dev>
In-Reply-To: <114461@nixpkgs.nixlore.dev>
References: <114461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114461#issuecomment-786841962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114461` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- pepper

  1 package failed to build and already failed to build on hydra master:

- salt: plain log <https://termbin.com/e5mt>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/f3297eb314d230277da128ddda7a6cd6/raw/index.html>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

salt:

build log of '/nix/store/hr0l9lw7nhzhi8633wdxdks8ncnwjayc-salt-3002.5' is not available
error: --- Error --- nix
build log of '/nix/store/hr0l9lw7nhzhi8633wdxdks8ncnwjayc-salt-3002.5' is not available
When evaluating attribute ‘salt’:
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/admin/salt/default.nix:29:15:
```
   |
29 |   patches = [ ./fix-libcrypto-loading.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
