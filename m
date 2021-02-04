From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdown2: 2.3.6 -> 2.4.0
Date: Thu, 04 Feb 2021 17:21:49 +0000
Message-ID: <111676.c773473862@nixpkgs.nixlore.dev>
In-Reply-To: <111676@nixpkgs.nixlore.dev>
References: <111676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111676#issuecomment-773473862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111676` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.json-schema-for-humans

10 packages built:

- fava
- json-schema-for-humans (python38Packages.json-schema-for-humans)
- maestral-gui
- python37Packages.json-schema-for-humans
- python37Packages.markdown2
- python37Packages.ramlfications
- python38Packages.markdown2
- python38Packages.ramlfications
- python39Packages.markdown2
- python39Packages.ramlfications

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.markdown2:

An avoidable string conversion got detected: `    rev = "${version}";`
Please do not convert variables to a string without modifying them but use them directly instead.

python38Packages.markdown2:

An avoidable string conversion got detected: `    rev = "${version}";`
Please do not convert variables to a string without modifying them but use them directly instead.

python39Packages.markdown2:

An avoidable string conversion got detected: `    rev = "${version}";`
Please do not convert variables to a string without modifying them but use them directly instead.
