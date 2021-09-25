From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.maxminddb: 2.1.0 -> 2.2.0
Date: Sat, 25 Sep 2021 06:24:33 +0000
Message-ID: <139385.c927019209@nixpkgs.nixlore.dev>
In-Reply-To: <139385@nixpkgs.nixlore.dev>
References: <139385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139385#issuecomment-927019209
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139385` at d9b9673f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages built successfully:

- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- python38Packages.ansible-base
- python38Packages.ansible-core
- python38Packages.ansible-lint
- python38Packages.geoip2
- python38Packages.maxminddb
- python38Packages.parsedmarc
- python38Packages.sopel
- python38Packages.ttp
- python39Packages.geoip2
- python39Packages.maxminddb
- python39Packages.parsedmarc
- python39Packages.sopel
- ttp (python39Packages.ttp)
- zeronet

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/maxminddb/default.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 139385` at d9b9673f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages built successfully:

- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- python38Packages.ansible-base
- python38Packages.ansible-core
- python38Packages.ansible-lint
- python38Packages.geoip2
- python38Packages.maxminddb
- python38Packages.parsedmarc
- python38Packages.sopel
- python38Packages.ttp
- python39Packages.geoip2
- python39Packages.maxminddb
- python39Packages.parsedmarc
- python39Packages.sopel
- ttp (python39Packages.ttp)
- zeronet

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/maxminddb/default.nix:32:5:
```
   |
32 |     maintainers = with maintainers; [ ];
   |     ^
```
