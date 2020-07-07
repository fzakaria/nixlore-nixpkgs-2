From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypubsub: init at 4.0.3
Date: Tue, 07 Jul 2020 18:26:44 +0000
Message-ID: <92385.r444145137@nixpkgs.nixlore.dev>
In-Reply-To: <92385@nixpkgs.nixlore.dev>
References: <92385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92385#pullrequestreview-444145137
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/yh9v8ckwagz58ibmr6fr79k9rb2my2ms-python2.7-pypubsub-4.0.3.drv' failed with exit code 1; last 10 log lines:
  adding 'Pypubsub-4.0.3.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./Pypubsub-4.0.3-py2-none-any.whl
  ERROR: Package 'Pypubsub' requires a different Python: 2.7.18 not in '>=3.3, <4'
  builder for '/nix/store/yh9v8ckwagz58ibmr6fr79k9rb2my2ms-python2.7-pypubsub-4.0.3.drv' failed with exit code 1
cannot build derivation '/nix/store/320rypwdvf6mhq27ch19rx77121013h7-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 1 copied (0.5 MiB), 0.0 MiB DL]
error: build of '/nix/store/320rypwdvf6mhq27ch19rx77121013h7-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/92385
1 package failed to build:
python27Packages.pypubsub

2 packages built:
python37Packages.pypubsub python38Packages.pypubsub
```
