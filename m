From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Wed, 29 Sep 2021 00:44:36 +0000
Message-ID: <127922.c929729299@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-929729299
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ballooned the size of zfs.ko.xz ten-fold for me, from 881K to 9.4M.  Other modules from ZFS are also affected, and the combined size increase means my initramfs no longer fits on my boot partition.  But it didn't increase the size of Linux itself at all, so presumably there's some change we can make to the ZFS package to fix this? 

I do agree it makes sense for this to be enabled by default.
