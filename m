From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Tue, 12 Apr 2022 02:15:31 +0000
Message-ID: <161005.c1095837163@nixpkgs.nixlore.dev>
In-Reply-To: <161005@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#issuecomment-1095837163
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alpine Linux is a very popular non-systemd distribution, which [supports powerpc64le](https://wiki.alpinelinux.org/wiki/Architecture).

I am going to try migrating my machines to it as a "userspace bootloader" for nixpkgs instead of the hand-rolled Alpine-equivalent (which is also busybox-based) that I am currently using.  The idea is that if `/nix/store` gets messed up you can always fall back to Alpine in order to fix things, sort of like the initrd shell (which is also busybox).
