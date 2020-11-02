From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-datareader: init at 0.9.0
Date: Mon, 02 Nov 2020 16:47:23 +0000
Message-ID: <102458.c720590345@nixpkgs.nixlore.dev>
In-Reply-To: <102458@nixpkgs.nixlore.dev>
References: <102458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102458#issuecomment-720590345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102458` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python27Packages.pandas-datareader

  2 packages built:

- python37Packages.pandas-datareader
- python38Packages.pandas-datareader
```
installing
Executing pipInstallPhase
/private/tmp/nix-build-python2.7-pandas-datareader-0.9.0.drv-0/pandas-datareader-0.9.0/dist /private/tmp/nix-build-python2.7-pandas-datareader-0.9.0.drv-0/pandas-datareader-0.9.0
DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
Processing ./pandas_datareader-0.9.0-py2-none-any.whl
ERROR: Package 'pandas-datareader' requires a different Python: 2.7.18 not in '>=3.6'
```
