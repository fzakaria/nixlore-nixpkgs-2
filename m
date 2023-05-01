From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ppp: 2.4.9 -> 2.5.0
Date: Mon, 01 May 2023 17:24:30 +0000
Message-ID: <217132.c1529978843@nixpkgs.nixlore.dev>
In-Reply-To: <217132@nixpkgs.nixlore.dev>
References: <217132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217132#issuecomment-1529978843
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uwww... pulling both merge patches wasn't enough.  With latest commit (and autoreconfHook) it also failed
```
/nix/store/arq10xrdh6yw3hgxils68cnjm0yr756a-coreutils-9.1/bin/install: cannot create regular file '/nix/store/ir41b0rw68hzd5g6mwq4nv6nmq3hbgdv-ppp-2.5.0/lib/pppd/2.5.0/nm-sstp-pppd-plugin.so': Permission denied
```
I don't know... I don't think I can spend that much time on this.
