From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junixsocket: 1.3 -> 2.3.4
Date: Thu, 22 Oct 2020 22:22:27 +0000
Message-ID: <98130.c714795187@nixpkgs.nixlore.dev>
In-Reply-To: <98130@nixpkgs.nixlore.dev>
References: <98130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98130#issuecomment-714795187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build:

```
unpacking sources                                                                                                                                                                           unpacking source archive /nix/store/7hwq3vgvzjyfzzh97d8i0ihsy8hly11k-junixsocket-dist-2.3.2-bin.tar.gz                                                                                      source root is junixsocket-dist-2.3.2                                                                                                                                                       setting SOURCE_DATE_EPOCH to timestamp 1583728005 of file junixsocket-dist-2.3.2/junixsocket-selftest-2.3.2-jar-with-dependencies.jar                                                       patching sources                                                                                                                                                                            configuring                                                                                                                                                                                 no configure script, doing nothing
building
no Makefile, doing nothing
running tests
builder for '/nix/store/4jzxz49alanrpi4b6la2nq5gcwia5k5k-junixsocket-2.3.2.drv' failed to produce output path '/nix/store/i41rrdn5q2171wq5wmx4lc8fds6nr4xv-junixsocket-2.3.2-lib'
error: build of '/nix/store/4jzxz49alanrpi4b6la2nq5gcwia5k5k-junixsocket-2.3.2.drv' failed
```
