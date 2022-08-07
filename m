From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.heatshrink2: init at 0.11.0
Date: Sun, 07 Aug 2022 00:12:58 +0000
Message-ID: <182185.c1207302102@nixpkgs.nixlore.dev>
In-Reply-To: <182185@nixpkgs.nixlore.dev>
References: <182185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182185#issuecomment-1207302102
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 182185` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python310Packages.heatshrink2
- python39Packages.heatshrink2

The package runs its tests properly. With the suggested change it LGTM!

resulting paths:
```
.../lib
.../lib/python3.10
.../lib/python3.10/site-packages
.../lib/python3.10/site-packages/heatshrink2
.../lib/python3.10/site-packages/heatshrink2/__init__.py
.../lib/python3.10/site-packages/heatshrink2/__main__.py
.../lib/python3.10/site-packages/heatshrink2/__pycache__
.../lib/python3.10/site-packages/heatshrink2/__pycache__/__init__.cpython-310.pyc
.../lib/python3.10/site-packages/heatshrink2/__pycache__/__main__.cpython-310.pyc
.../lib/python3.10/site-packages/heatshrink2/__pycache__/streams.cpython-310.pyc
.../lib/python3.10/site-packages/heatshrink2/__pycache__/version.cpython-310.pyc
.../lib/python3.10/site-packages/heatshrink2/core.cpython-310-x86_64-linux-gnu.so
.../lib/python3.10/site-packages/heatshrink2/streams.py
.../lib/python3.10/site-packages/heatshrink2/version.py
.../lib/python3.10/site-packages/heatshrink2-0.11.0.dist-info
.../lib/python3.10/site-packages/heatshrink2-0.11.0.dist-info/INSTALLER
.../lib/python3.10/site-packages/heatshrink2-0.11.0.dist-info/LICENSE
.../lib/python3.10/site-packages/heatshrink2-0.11.0.dist-info/METADATA
.../lib/python3.10/site-packages/heatshrink2-0.11.0.dist-info/RECORD
.../lib/python3.10/site-packages/heatshrink2-0.11.0.dist-info/REQUESTED
.../lib/python3.10/site-packages/heatshrink2-0.11.0.dist-info/WHEEL
.../lib/python3.10/site-packages/heatshrink2-0.11.0.dist-info/direct_url.json
.../lib/python3.10/site-packages/heatshrink2-0.11.0.dist-info/top_level.txt
.../nix-support
.../nix-support/propagated-build-inputs
```
