From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: add option to change make command
Date: Mon, 12 Apr 2021 15:05:59 +0000
Message-ID: <118932.r633652237@nixpkgs.nixlore.dev>
In-Reply-To: <118932@nixpkgs.nixlore.dev>
References: <118932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118932#pullrequestreview-633652237
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice improvement, ok for the changes to hikari. Built hikari locally from https://github.com/alyssais/nixpkgs/archive/refs/heads/custom-make.tar.gz, unfortunately:

```
build flags: -j16 -l16 SHELL=/nix/store/jdj3ykc7ihngqxr255hcv6310pjvw2if-bash-4.4-p23/bin/bash PREFIX=\$\(out\) WITH_POSIX_C_SOURCE=YES WITH_GAMMACONTROL=YES WITH_LAYERSHELL=YES WITH_SCREENCOPY=YES WITH_XWAYLAND=YES
usage: bmake [-BeikNnqrstWwX]
            [-C directory] [-D variable] [-d flags] [-f makefile]
            [-I directory] [-J private] [-j max_jobs] [-m directory] [-T file]
            [-V variable] [-v variable] [variable=value] [target ...]
```
