From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-cli: 2.17.1 -> 2.18.0, bump python3Packages.azure* packages
Date: Thu, 28 Jan 2021 08:47:35 +0000
Message-ID: <110990.c768897019@nixpkgs.nixlore.dev>
In-Reply-To: <110990@nixpkgs.nixlore.dev>
References: <110990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110990#issuecomment-768897019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110990` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- python39Packages.azure-mgmt-botservice
- python39Packages.azure-mgmt-cdn
- python39Packages.azure-mgmt-reservations

  2 packages failed to build and are new build failures:

- python37Packages.azure-mgmt-cdn: log https://termbin.com/9i9n <https://termbin.com/9i9n>
- python38Packages.azure-mgmt-cdn: log https://termbin.com/gddx <https://termbin.com/gddx>

5 packages built:

- azure-cli
- python37Packages.azure-mgmt-botservice
- python37Packages.azure-mgmt-reservations
- python38Packages.azure-mgmt-botservice
- python38Packages.azure-mgmt-reservations

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

azure-cli:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'wheel==0.30.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
