From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 5.19 -> 6.0
Date: Tue, 01 Nov 2022 10:46:25 +0000
Message-ID: <198781.r1163149757@nixpkgs.nixlore.dev>
In-Reply-To: <198781@nixpkgs.nixlore.dev>
References: <198781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198781#pullrequestreview-1163149757
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 198781` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package blacklisted:

- tests.nixos-functions.nixos-test

3 packages built:

- libabigail
- strace
- tests.testers.nixosTest-example

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

tests.nixos-functions.nixos-test:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

tests.testers.nixosTest-example:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
