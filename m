From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orchis: init at 2021-01-22
Date: Sun, 31 Jan 2021 20:21:57 +0000
Message-ID: <111347.c770444383@nixpkgs.nixlore.dev>
In-Reply-To: <111347@nixpkgs.nixlore.dev>
References: <111347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111347#issuecomment-770444383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111347` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- orchis

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

orchis:

An avoidable string conversion got detected: `    rev = "${version}";`
Please do not convert variable to a string without adding a string like `v`.
