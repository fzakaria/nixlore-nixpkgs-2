From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gospider,pythonPackages.vcver,pythonPackages.pysvn,netease-music-tui: Small fixes
Date: Thu, 31 Dec 2020 02:25:22 +0000
Message-ID: <107990.c752819926@nixpkgs.nixlore.dev>
In-Reply-To: <107990@nixpkgs.nixlore.dev>
References: <107990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107990#issuecomment-752819926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107990` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python37Packages.pyipp
- python37Packages.pysvn
- python38Packages.pyipp
- python38Packages.pysvn
- python39Packages.pyipp
- python39Packages.pysvn

  6 packages built:

- python37Packages.deepmerge
- python37Packages.vcver
- python38Packages.deepmerge
- python38Packages.vcver
- python39Packages.deepmerge
- python39Packages.vcver

pysvn
```
  Compile: generate_svn_error_codes/generate_svn_error_codes.cpp into generate_svn_error_codes.o                                                                                              /nix/store/rdbq2q75ysh13gis328k7vwwf4s22hvw-bash-4.4-p23/bin/bash: g++: command not found                                                                                                   make: *** [Makefile:203: generate_svn_error_codes.o] Error 127
```
pyipp fails because of sandbox.
