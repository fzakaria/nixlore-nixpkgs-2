From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmlschema: 1.4.1 -> 1.5.3
Date: Wed, 24 Mar 2021 06:19:24 +0000
Message-ID: <117445.c805534744@nixpkgs.nixlore.dev>
In-Reply-To: <117445@nixpkgs.nixlore.dev>
References: <117445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117445#issuecomment-805534744
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117445` at ee41f0e0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- matrix-synapse
- python38Packages.fints
- python38Packages.pysaml2
- python38Packages.sepaxml
- python38Packages.xmlschema
- python39Packages.fints
- python39Packages.pysaml2
- python39Packages.sepaxml
- python39Packages.xmlschema

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'elementpath~=2.0.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/xmlschema/default.nix:39:0:
```
   |
39 |     description = "XML Schema validator and data conversion library for Python";
   | ^
```
--------

Result of `nixpkgs-review pr 117445` at ee41f0e0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- matrix-synapse
- python38Packages.fints
- python38Packages.pysaml2
- python38Packages.sepaxml
- python38Packages.xmlschema
- python39Packages.fints
- python39Packages.pysaml2
- python39Packages.sepaxml
- python39Packages.xmlschema

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'elementpath~=2.0.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/xmlschema/default.nix:39:0:
```
   |
39 |     description = "XML Schema validator and data conversion library for Python";
   | ^
```
