From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-cloud-asset: 3.4.0 -> 3.5.0
Date: Wed, 08 Sep 2021 12:52:03 +0000
Message-ID: <137083.c915211378@nixpkgs.nixlore.dev>
In-Reply-To: <137083@nixpkgs.nixlore.dev>
References: <137083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137083#issuecomment-915211378
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137083` at 5d56aee6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.google-cloud-asset
- python39Packages.google-cloud-asset

  2 suggestions:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/google-cloud-asset/default.nix:12:3:
```
   |
12 | , pytest
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"google-cloud-org-policy >= 0.1.2, < 0.2.0dev"' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/google-cloud-asset/default.nix:54:0:
```
   |
54 |     description = "Python Client for Google Cloud Asset API";
   | ^
```
--------

Result of `nixpkgs-review pr 137083` at 5d56aee6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.google-cloud-asset
- python39Packages.google-cloud-asset

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"google-cloud-org-policy >= 0.1.2, < 0.2.0dev"' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/google-cloud-asset/default.nix:54:0:
```
   |
54 |     description = "Python Client for Google Cloud Asset API";
   | ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/google-cloud-asset/default.nix:12:3:
```
   |
12 | , pytest
   |   ^
```
