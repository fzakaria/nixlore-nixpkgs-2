From: "NotAFile" <NotAFile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enable Multi-Gen LRU in the linux kernel config
Date: Wed, 21 Dec 2022 22:47:07 +0000
Message-ID: <205269.c1362192039@nixpkgs.nixlore.dev>
In-Reply-To: <205269@nixpkgs.nixlore.dev>
References: <205269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205269#issuecomment-1362192039
X-GitHub-Login: NotAFile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, these are the states in other distros:

Arch Linux: LRU_GEN=y, LRU_GEN_ENABLED=y (https://github.com/archlinux/svntogit-packages/blob/52d130003058f99d7a4b7144747a93f0444bceac/trunk/config#L1136)
Debian: LRU_GEN=y, LRU_GEN_ENABLED is not set (https://salsa.debian.org/kernel-team/linux/-/blob/c96789d448bb51b5f22793a28eb3bc8f8d7f03ee/debian/config/config#L6798)
