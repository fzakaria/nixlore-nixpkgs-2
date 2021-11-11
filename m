From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc-bootstrap: 1.19.0 -> 1.25.0
Date: Thu, 11 Nov 2021 12:07:16 +0000
Message-ID: <145311.c966249605@nixpkgs.nixlore.dev>
In-Reply-To: <145311@nixpkgs.nixlore.dev>
References: <145311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145311#issuecomment-966249605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 145311` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

11 packages built:

- Literate
- cheesecutter
- dtools
- dub
- gtkd
- ldc
- lumpy
- onedrive
- rund
- sambamba
- tilix

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

tilix:

An avoidable string conversion got detected: `    rev = "${version}";`
Please do not convert variables to a string without modifying them but use them directly instead.
