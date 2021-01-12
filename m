From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.virtual-display: 1.3.2 -> 2.0
Date: Tue, 12 Jan 2021 23:59:27 +0000
Message-ID: <109098.c759113113@nixpkgs.nixlore.dev>
In-Reply-To: <109098@nixpkgs.nixlore.dev>
References: <109098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109098#issuecomment-759113113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109098` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- python39Packages.powerline: log was empty

22 packages built:

- autotiling
- flashfocus
- i3-balance-workspace
- i3-resurrect
- i3-wk-switch
- i3altlayout
- powerline (python38Packages.powerline)
- python37Packages.i3ipc
- python37Packages.powerline
- python37Packages.py3status
- python37Packages.pytest-xvfb
- python37Packages.virtual-display
- python38Packages.i3ipc
- python38Packages.py3status
- python38Packages.pytest-xvfb
- python38Packages.virtual-display
- python39Packages.i3ipc
- python39Packages.py3status
- python39Packages.pytest-xvfb
- python39Packages.virtual-display
- raiseorlaunch
- sway-contrib.inactive-windows-transparency

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.pytest-xvfb:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.pytest-xvfb:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.pytest-xvfb:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
