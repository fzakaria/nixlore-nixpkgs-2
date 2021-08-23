From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pycurl: 7.43.0.6 -> 7.44.1
Date: Mon, 23 Aug 2021 17:01:19 +0000
Message-ID: <135380.c903950351@nixpkgs.nixlore.dev>
In-Reply-To: <135380@nixpkgs.nixlore.dev>
References: <135380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135380#issuecomment-903950351
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135380` at 924fb026 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages built successfully:

- haskellPackages.nvfetcher
- nvchecker (python39Packages.nvchecker)
- nvfetcher
- pyCA
- python38Packages.bugwarrior
- python38Packages.nvchecker
- python38Packages.osc
- python38Packages.patator
- python38Packages.pycurl
- python38Packages.urlgrabber
- python38Packages.wfuzz
- python39Packages.bugwarrior
- python39Packages.osc
- python39Packages.pycurl
- python39Packages.urlgrabber
- wfuzz (python39Packages.wfuzz)
- system-config-printer
- udocker

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pycurl/default.nix:82:5:
```
   |
82 |     maintainers = with maintainers; [];
   |     ^
```
--------

Result of `nixpkgs-review pr 135380` at 924fb026 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages built successfully:

- haskellPackages.nvfetcher
- nvchecker (python39Packages.nvchecker)
- nvfetcher
- pyCA
- python38Packages.bugwarrior
- python38Packages.nvchecker
- python38Packages.osc
- python38Packages.pycurl
- python38Packages.urlgrabber
- python38Packages.wfuzz
- python39Packages.bugwarrior
- python39Packages.osc
- python39Packages.pycurl
- python39Packages.urlgrabber
- wfuzz (python39Packages.wfuzz)
- system-config-printer
- udocker

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pycurl/default.nix:82:5:
```
   |
82 |     maintainers = with maintainers; [];
   |     ^
```
