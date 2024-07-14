From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: add patch to support ZFS zstd compression on root
Date: Sun, 14 Jul 2024 15:29:44 +0000
Message-ID: <246363.c2227387208@nixpkgs.nixlore.dev>
In-Reply-To: <246363@nixpkgs.nixlore.dev>
References: <246363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246363#issuecomment-2227387208
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently a different version of the ZFS zstd compression patch had been accepted upstream after the 2.12 release:

https://git.savannah.gnu.org/cgit/grub.git/commit/?id=f96df6fe9f6faa328c82820af88f14af07b2c9b9

(but it probably needs some other patches to apply cleanly, like https://git.savannah.gnu.org/cgit/grub.git/commit/?id=c464f1ec3486469cc47718a4de6730fefd1d9bf4).
