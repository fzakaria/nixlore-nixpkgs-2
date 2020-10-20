From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Tue, 20 Oct 2020 18:11:23 +0000
Message-ID: <100861.c713043937@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-713043937
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Well, indeed Mathematica in my case is not such a shell script:
```
$ cat $(readlink -f $(which mathematica))
#!/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/sh
export QT_XKB_CONFIG_ROOT="/nix/store/bgmq0wr9jwim83hh5yndj8c82wvj67mz-xkeyboard-config-2.27/share/X11/xkb"

export LD_LIBRARY_PATH=/nix/store/9sfmwj09ij65qnc8dgv8h56gf12b60nn-zlib-1.2.11/lib:/nix/store/vran8acwir59772hj4vscr7zribvp7l5-gcc-9.3.0-lib/lib:/nix/store/ds88kjj0ivviba20wbjib77zk2k68yy1-libssh2-1.9.0/lib:${LD_LIBRARY_PATH}

#
#  Mathematica 12.1 Front End command file
#  Copyright 1988-2020 Wolfram Research, Inc.
...
```
