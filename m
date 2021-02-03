From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivy: 0.9.3 -> 1.0.0
Date: Wed, 03 Feb 2021 12:29:19 +0000
Message-ID: <107106.c772472362@nixpkgs.nixlore.dev>
In-Reply-To: <107106@nixpkgs.nixlore.dev>
References: <107106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107106#issuecomment-772472362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107106` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- archivy

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

archivy:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'watchdog ==' doesn't match anything in file 'requirements.txt'
```
Please check the offending substituteInPlace for typos or changes in source.
