From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.35.1 -> 0.36.0
Date: Wed, 27 Jan 2021 10:08:52 +0000
Message-ID: <110896.c768178296@nixpkgs.nixlore.dev>
In-Reply-To: <110896@nixpkgs.nixlore.dev>
References: <110896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110896#issuecomment-768178296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110896` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- oq: log https://termbin.com/ucoa <https://termbin.com/ucoa>

  1 package failed to build and are new build failure:

- ameba: log https://termbin.com/bivnl <https://termbin.com/bivnl>

4 packages built:

- crystal (crystal_0_36)
- crystal2nix
- icr
- lucky-cli

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

crystal:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '{% if flag?(:gnu) %}"listen: "{% else %}"bind: "{% end %}' doesn't match anything in file 'spec/std/socket/tcp_server_spec.cr'
substituteStream(): WARNING: pattern '01 Jan 2020' doesn't match anything in file 'spec/std/http/cookie_spec.cr'
```
Please check the offending substituteInPlace for typos or changes in source.
