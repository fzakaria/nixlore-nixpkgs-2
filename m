From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thonny: 4.1.1 -> 4.1.2
Date: Thu, 17 Aug 2023 20:33:00 +0000
Message-ID: <249517.r1583422655@nixpkgs.nixlore.dev>
In-Reply-To: <249517@nixpkgs.nixlore.dev>
References: <249517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249517#pullrequestreview-1583422655
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 249517` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- thonny
- thonny.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

thonny.dist:

got build log for '/nix/store/g7db8ni8fv9cl9vi85fm0zn9h8iia7kv-thonny-4.1.2-dist' from 'daemon'
When evaluating attribute ‘thonny.dist’:
warning: unused-argument
Unused argument: `tk`.
Near pkgs/applications/editors/thonny/default.nix:1:34:
```
  |
1 | { lib, fetchFromGitHub, python3, tk, makeDesktopItem, copyDesktopItems }:
  |                                  ^
```
thonny:

got build log for '/nix/store/hgq6hbl71ii0m4wwdxkgyz1pfv3a1kfh-thonny-4.1.2' from 'daemon'
When evaluating attribute ‘thonny’:
warning: unused-argument
Unused argument: `tk`.
Near pkgs/applications/editors/thonny/default.nix:1:34:
```
  |
1 | { lib, fetchFromGitHub, python3, tk, makeDesktopItem, copyDesktopItems }:
  |                                  ^
```

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
