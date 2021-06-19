From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: regular segfaults
Date: Sat, 19 Jun 2021 11:35:41 +0000
Message-ID: <127413.c864394465@nixpkgs.nixlore.dev>
In-Reply-To: <127413@nixpkgs.nixlore.dev>
References: <127413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127413#issuecomment-864394465
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange :o IIRC I didn't experience a single Sway 1.6 crash on nixos-unstable (only a few other bugs and many `swaylock` crashes) and all of the major dependencies (wayland, libdrm, mesa, glibc, etc.) should still match (although that'll change soon with the recent merge of `staging`).

Has it maybe something to do with the way you start `swaylock` (because that one unfortunately tends to crash lately)?
Or are you e.g. using a customized/hardened Linux kernel, `environment.memoryAllocator.provider`, mixing Nixpkgs revisions, etc.?

Sway crashes might also be driver related (not necessarily in this case but in general).
