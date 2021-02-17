From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl: Small fixes around the phase definitions
Date: Wed, 17 Feb 2021 10:59:32 +0000
Message-ID: <113390.c780477120@nixpkgs.nixlore.dev>
In-Reply-To: <113390@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390#issuecomment-780477120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113390` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- sbcl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

sbcl:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'gcc' doesn't match anything in file 'src/runtime/Config.x86-64-darwin'
substituteStream(): WARNING: pattern 'mmacosx-version-min=10.4' doesn't match anything in file 'src/runtime/Config.x86-64-darwin'
```
Please check the offending substituteInPlace for typos or changes in source.
