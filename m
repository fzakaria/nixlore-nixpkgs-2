From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] ipfs: refactor {0.6, 0.7} -> 0.7
Date: Sun, 01 Nov 2020 23:51:16 +0000
Message-ID: <102400.c720172268@nixpkgs.nixlore.dev>
In-Reply-To: <102400@nixpkgs.nixlore.dev>
References: <102400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102400#issuecomment-720172268
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Also, this PR basically tries to undo part of #100676, where you already asked why IPFS was split into two versions. Has anything changed to now warrant undoing that?

I believe the split was unnecessary, I have been trying both ipfs-0.6 and ipfs-0.7 on nixos-20.09 and while there are some breaking changes between the two non are either user facing nor are there breaking issues for the `./nixos/modules/services/network-filesystems/ipfs.nix` NixOS service that currently has no way of changing from the current default 0.6 version to the 0.7 version.

I was pondering on whether to add a "pkg" option to the NixOS service in `master` and then backport to `20.09` but decided to backport the latest version instead.
