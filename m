From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pythonImportsCheck` doesn't work with nonstandard `installPhase`
Date: Sun, 29 May 2022 03:21:03 +0000
Message-ID: <175227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175227
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It relies on the `installPhase` doing
```sh
export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
```
I noticed this while trying to use `pythonImportsCheck` for `python3Packages.pysvn`.

cc @FRidh @jonringer @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175227
