From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetpan: 1.9.3 -> 1.9.4
Date: Mon, 18 Jan 2021 17:34:40 +0000
Message-ID: <99332.c762387033@nixpkgs.nixlore.dev>
In-Reply-To: <99332@nixpkgs.nixlore.dev>
References: <99332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99332#issuecomment-762387033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 99332` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- claws-mail
- claws-mail-gtk3
- libetpan
- mailcore2

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

mailcore2:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'tidy/tidy.h' doesn't match anything in file 'CMakeLists.txt'
```
Please check the offending substituteInPlace for typos or changes in source.
