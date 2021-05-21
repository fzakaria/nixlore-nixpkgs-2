From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.elementpath: 2.2.1 -> 2.2.2
Date: Fri, 21 May 2021 07:14:36 +0000
Message-ID: <123862.c845718419@nixpkgs.nixlore.dev>
In-Reply-To: <123862@nixpkgs.nixlore.dev>
References: <123862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123862#issuecomment-845718419
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123862` at b24e9df2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- banking
- cyclonedx-python
- matrix-synapse
- python38Packages.elementpath
- python38Packages.fints
- python38Packages.pysaml2
- python38Packages.sepaxml
- python38Packages.xmlschema
- python39Packages.elementpath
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

Result of `nixpkgs-review pr 123862` at b24e9df2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- banking
- cyclonedx-python
- matrix-synapse
- python38Packages.elementpath
- python38Packages.fints
- python38Packages.pysaml2
- python38Packages.sepaxml
- python38Packages.xmlschema
- python39Packages.elementpath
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
