From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentencepiece: 0.1.94 -> 0.1.95
Date: Sat, 16 Jan 2021 12:18:00 +0000
Message-ID: <109503.c761554553@nixpkgs.nixlore.dev>
In-Reply-To: <109503@nixpkgs.nixlore.dev>
References: <109503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109503#issuecomment-761554553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109503` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python37Packages.sentencepiece: log was empty
- python38Packages.sentencepiece: log was empty
- python39Packages.sentencepiece: log was empty
- sentencepiece: log was empty

Fails because of gperftools.
```
builder for '/nix/store/31v0wys0dz9clxyvjx3lc3jrnwnl3iqh-gperftools-2.8.drv' failed with exit code 1; last 10 log lines:                                                                      checking for fcntl.h... yes                                                                                                                                                                 checking for grp.h... yes                                                                                                                                                                   checking for pwd.h... yes                                                                                                                                                                   checking for sys/resource.h... yes                                                                                                                                                          checking for valgrind.h... no                                                                                                                                                               checking for sys/cdefs.h... yes                                                                                                                                                             checking for features.h... (cached) no                                                                                                                                                      checking how clang reports undeclared, standard C functions... configure: error: in `/private/tmp/nix-build-gperftools-2.8.drv-0/gperftools-2.8':                                           configure: error: cannot detect from compiler exit status or warnings                                                                                                                       See `config.log' for more details 
```
