From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 29 Jan 2021 22:56:40 +0000
Message-ID: <105026.c770093571@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-770093571
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that ctags that comes with `developer_cmds` ([link](https://opensource.apple.com/tarballs/developer_cmds/)) on macos is different from `ctags` ([link](http://svn.code.sf.net/p/ctags/code/trunk/)), which is 10y+ old and doesn't compile. Does it make sense to use more alive `universal-ctags` instead in `xcbuild`?

* https://github.com/NixOS/nixpkgs/blob/969befb51cc/pkgs/development/tools/xcbuild/toolchains.nix#L61

#111216 bumps `universal-ctags` version and switches it from python2 to python3.
