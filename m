From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.2 -> 2.3.1
Date: Tue, 12 Jan 2021 00:48:12 +0000
Message-ID: <103844.c758318906@nixpkgs.nixlore.dev>
In-Reply-To: <103844@nixpkgs.nixlore.dev>
References: <103844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103844#issuecomment-758318906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 103844` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- onionshare
- onionshare-gui

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

onionshare-gui:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
