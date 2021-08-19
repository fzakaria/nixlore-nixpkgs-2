From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.strictyaml: 1.4.2 -> 1.4.4
Date: Thu, 19 Aug 2021 15:04:26 +0000
Message-ID: <134746.c901992010@nixpkgs.nixlore.dev>
In-Reply-To: <134746@nixpkgs.nixlore.dev>
References: <134746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134746#issuecomment-901992010
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134746` at 9fd133cc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- devpi-client
- devpi-server
- python38Packages.strictyaml
- python39Packages.strictyaml

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'ruamel.yaml==0.17.4' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/strictyaml/default.nix:32:0:
```
   |
32 |     description = "Strict, typed YAML parser";
   | ^
```
--------

Result of `nixpkgs-review pr 134746` at 9fd133cc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- devpi-client
- devpi-server
- python38Packages.strictyaml
- python39Packages.strictyaml

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'ruamel.yaml==0.17.4' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/strictyaml/default.nix:32:0:
```
   |
32 |     description = "Strict, typed YAML parser";
   | ^
```
