From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: Speed up tests with squashfs instead of stored ext4 image
Date: Sat, 16 Jul 2022 17:12:00 +0000
Message-ID: <181537.c1186242670@nixpkgs.nixlore.dev>
In-Reply-To: <181537@nixpkgs.nixlore.dev>
References: <181537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181537#issuecomment-1186242670
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was looking at EROFS, and it's just like squashfs but [faster](https://www.usenix.org/system/files/atc19-gao.pdf), it seems like a good option for this PR.

I'll have to correct you on that. It is a great option :D

I ignored this one at first because its image creation tool does not support an include list, but I've come up with a workaround for that using regexes. (and I do realize I have two problems now)

New PR: #181746
