From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xlib: 0.28 -> 0.29
Date: Thu, 07 Jan 2021 10:33:52 +0000
Message-ID: <108619.c756032377@nixpkgs.nixlore.dev>
In-Reply-To: <108619@nixpkgs.nixlore.dev>
References: <108619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108619#issuecomment-756032377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108619` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- python39Packages.powerline: log was empty

41 packages built:

- autokey
- autotiling
- caffeine-ng
- dockbarx
- flashfocus
- gnome3.accerciser
- i3-balance-workspace
- i3-resurrect
- i3-wk-switch
- i3altlayout
- jellyfin-mpv-shim
- neap
- plover.dev
- plover.stable
- powerline (python38Packages.powerline)
- python37Packages.ewmh
- python37Packages.i3ipc
- python37Packages.powerline
- python37Packages.py3status
- python37Packages.pynput
- python37Packages.pystray
- python37Packages.ueberzug
- python37Packages.xlib
- python38Packages.ewmh
- python38Packages.i3ipc
- python38Packages.py3status
- python38Packages.pynput
- python38Packages.pystray
- ueberzug (python38Packages.ueberzug)
- python38Packages.xlib
- python39Packages.ewmh
- python39Packages.i3ipc
- python39Packages.py3status
- python39Packages.pystray
- python39Packages.ueberzug
- python39Packages.xlib
- raiseorlaunch
- remarkable-mouse
- safeeyes
- sway-contrib.inactive-windows-transparency
- xfce.xfce4-dockbarx-plugin (xfce.xfce4_dockbarx_plugin)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

dockbarx:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

i3altlayout:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

raiseorlaunch:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

remarkable-mouse:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
