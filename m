From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 09 Feb 2021 22:01:40 +0000
Message-ID: <105026.c776272983@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-776272983
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* https://github.com/bobrik/nixpkgs/commit/585e18c80409f3fd0d9f1c393ef0b2c7609eff1b fixes `darwin.shell_cmds` build.
* ~https://github.com/bobrik/nixpkgs/commit/3dbd6c7f87471583a54d92281afb212cb610e6d0~ https://github.com/bobrik/nixpkgs/commit/005058d34ba26eaa6aaf11be13ce86af119dd374 adds missing framework dependencies, fixing `tk` and audio dependent builds among other things.

--- 

What's the plan for Python 3.7 and older? Seems like support for Apple silicon starts with 3.8:

* https://bugs.python.org/issue41100

2647 out of 7628 failing packages are Python 3.7 related, and there are probably more failures in dependent packages.
