From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: removed unneeded make configure invocation and build inputs
Date: Fri, 28 Jul 2023 13:21:27 +0000
Message-ID: <233765.c1655675950@nixpkgs.nixlore.dev>
In-Reply-To: <233765@nixpkgs.nixlore.dev>
References: <233765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233765#issuecomment-1655675950
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao why libtool was removed? With this version I'm getting:
```shell
error: builder for '/nix/store/m82hdrqbr9pd8hn4p9dpm81rwnp2fwv4-xfsprogs-git.drv' failed with exit code 2;
       last 10 log lines:
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > patching script interpreter paths in ./install-sh
       > find: './install-sh': No such file or directory
       > no configure script, doing nothing
       > building
       > build flags: -j12 SHELL=/nix/store/a7f7xfp9wyghf44yv6l6fv9dfw492hd3-bash-5.2-p15/bin/bash
       > libtoolize -c -i -f
       > /nix/store/a7f7xfp9wyghf44yv6l6fv9dfw492hd3-bash-5.2-p15/bin/bash: line 1: libtoolize: command not found
       > make: *** [Makefile:111: configure] Error 127
```
