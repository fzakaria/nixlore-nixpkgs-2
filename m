From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.canonicaljson: add setuptools dependency
Date: Fri, 30 Sep 2022 10:11:54 +0000
Message-ID: <193662.c1263379392@nixpkgs.nixlore.dev>
In-Reply-To: <193662@nixpkgs.nixlore.dev>
References: <193662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193662#issuecomment-1263379392
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds for me. Also note that there's a [dependency](https://github.com/matrix-org/python-canonicaljson/blob/main/pyproject.toml#L10) on `setuptools_scm` which probably needs to be added.

The output does have the corrrect version, so it does not seem necessary right now.

```
lib/
lib/python3.10/
lib/python3.10/site-packages/
lib/python3.10/site-packages/canonicaljson/
lib/python3.10/site-packages/canonicaljson/__init__.py
lib/python3.10/site-packages/canonicaljson/__pycache__/
lib/python3.10/site-packages/canonicaljson/__pycache__/__init__.cpython-310.pyc
lib/python3.10/site-packages/canonicaljson/py.typed
lib/python3.10/site-packages/canonicaljson-1.6.3.dist-info/
lib/python3.10/site-packages/canonicaljson-1.6.3.dist-info/INSTALLER
lib/python3.10/site-packages/canonicaljson-1.6.3.dist-info/LICENSE
lib/python3.10/site-packages/canonicaljson-1.6.3.dist-info/METADATA
lib/python3.10/site-packages/canonicaljson-1.6.3.dist-info/RECORD
lib/python3.10/site-packages/canonicaljson-1.6.3.dist-info/REQUESTED
lib/python3.10/site-packages/canonicaljson-1.6.3.dist-info/WHEEL
lib/python3.10/site-packages/canonicaljson-1.6.3.dist-info/direct_url.json
lib/python3.10/site-packages/canonicaljson-1.6.3.dist-info/top_level.txt
lib/python3.10/site-packages/canonicaljson-1.6.3.dist-info/zip-safe
nix-support/
nix-support/propagated-build-inputs
