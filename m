From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS autoexpand doesn't work
Date: Sat, 12 Dec 2020 14:30:11 +0000
Message-ID: <106745.c743764251@nixpkgs.nixlore.dev>
In-Reply-To: <106745@nixpkgs.nixlore.dev>
References: <106745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106745#issuecomment-743764251
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They seems to use `zpool reopen` for that in their tests:

https://github.com/openzfs/zfs/blob/b2255edcc0099e62ad46a3dd9d64537663c6aee3/tests/zfs-tests/tests/functional/cli_root/zpool_expand/zpool_expand_002_pos.ksh#L90
