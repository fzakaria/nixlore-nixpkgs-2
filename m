From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Wed, 10 Feb 2021 09:26:56 +0000
Message-ID: <112434.c776569317@nixpkgs.nixlore.dev>
In-Reply-To: <112434@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#issuecomment-776569317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112434` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and are new build failures:

- python37Packages.angr: log was empty
- python37Packages.cle: log was empty
- python38Packages.angr: log was empty
- python38Packages.cle: log was empty
- python39Packages.angr: log was empty
- python39Packages.cle: log was empty

3 packages built:

- python37Packages.pyxbe
- python38Packages.pyxbe
- python39Packages.pyxbe
```
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nixbuilder for '/nix/store/w61xj5552s9pci90shm501kmc11n56i3-python3.9-pyvex-9.0.5739.drv' failed with exit code 1; last 10 log lines:                                                            /bin/sh: gcc: command not found                                                                                                                                                             /bin/sh: gcc: command not found                                                                                                                                                             make: *** [Makefile:40: analysis.o] Error 127                                                                                                                                               make: *** Waiting for unfinished jobs....                                                                                                                                                   make: *** [Makefile:40: pyvex.o] Error 127                                                                                                                                                  /bin/sh: gcc: command not found                                                                                                                                                             make: *** [Makefile:40: logging.o] Error 127                                                                                                                                                /bin/sh: gcc: command not found                                                                                                                                                             make: *** [Makefile:40: postprocess.o] Error 127                                                                                                                                            error: Unable to build libpyvex.                                                                                                                                                          error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix1 dependencies of derivation '/nix/store/nzhjfqw09rqwcmw3nm3aiasik6qhzjaq-python3.9-ailment-9.0.5739.drv' failed to build                                                                   error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix1 dependencies of derivation '/nix/store/zh8bs52xfg09z2jriv8sgbamlz28ikgb-python3.7-cle-9.0.5739.drv' failed to build                                                                       error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix1 dependencies of derivation '/nix/store/xsiq4bxiagcwnakyizcyndszafrf19w6-python3.8-cle-9.0.5739.drv' failed to build                                                                       error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix1 dependencies of derivation '/nix/store/hqwsb2z6l7w0vrk7q03ypwhfgpjmq5a0-python3.9-cle-9.0.5739.drv' failed to build                                                                       error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix3 dependencies of derivation '/nix/store/z8ci6h148javbl81cjbm2bgcrfr6mh2a-python3.7-angr-9.0.5739.drv' failed to build                                                                      error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix3 dependencies of derivation '/nix/store/80q48b6fvr24vlkb84ydjb44lwxxr2bd-python3.8-angr-9.0.5739.drv' failed to build
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix3 dependencies of derivation '/nix/store/jzrwg38s63qz9lcaqhm12021pghbmzn5-python3.9-angr-9.0.5739.drv' failed to build
```
