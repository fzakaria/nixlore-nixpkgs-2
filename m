From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 18:23:19 +0000
Message-ID: <209870.c1427099125@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1427099125
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, should we start the jobset?

Please wait at least another 8 hours while I:

- [ ] rebuild my workstation with the rebased PR

Other items on my to-do list:

- [ ] simplify the set of `enableFoo` flags, and make a table of whatever are left as @trofi [suggested](https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093813097)
- [ ] try to remove the extra `patchelf *.so` from the `xgcc` build, or at least document exactly why it is there
