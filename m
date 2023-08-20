From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.datashader: 0.15.1 -> 0.15.2
Date: Sun, 20 Aug 2023 18:48:04 +0000
Message-ID: <250082.r1585949344@nixpkgs.nixlore.dev>
In-Reply-To: <250082@nixpkgs.nixlore.dev>
References: <250082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250082#pullrequestreview-1585949344
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 250082` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- python310Packages.datashader
- python310Packages.datashader.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.datashader.dist:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/j9lnb48l936vnp5dfzxcqia8fj7b4lvf-python3.10-datashader-0.15.2-dist' from 'daemon'
When evaluating attribute ‘python310Packages.datashader.dist’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'dask[complete]' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/datashader/default.nix:98:
```
   |
98 |     description = "Data visualization toolchain based on aggregating into a grid";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'xarray >=0.9.6' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/datashader/default.nix:98:
```
   |
98 |     description = "Data visualization toolchain based on aggregating into a grid";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.datashader:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

got build log for '/nix/store/wyg1w72nv19wr14jafbh21df1rjya360-python3.10-datashader-0.15.2' from 'daemon'
When evaluating attribute ‘python310Packages.datashader’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'dask[complete]' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/datashader/default.nix:98:
```
   |
98 |     description = "Data visualization toolchain based on aggregating into a grid";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'xarray >=0.9.6' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/datashader/default.nix:98:
```
   |
98 |     description = "Data visualization toolchain based on aggregating into a grid";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
