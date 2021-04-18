From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cython: move gdb to checkInputs
Date: Sun, 18 Apr 2021 18:03:44 +0000
Message-ID: <119815.c822033600@nixpkgs.nixlore.dev>
In-Reply-To: <119815@nixpkgs.nixlore.dev>
References: <119815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119815#issuecomment-822033600
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this change could break the debugging feature of cython https://cython.readthedocs.io/en/latest/src/userguide/debugging.html

I've looked briefly at the source code, I don't think it can make a difference
https://github.com/cython/cython/blob/3048be77631d91ddf9210c34f8de436ab70d7c04/Cython/Debugger/Cygdb.py#L112-L114
