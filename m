From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: prefix PATH of fuse
Date: Thu, 05 Jan 2023 13:13:37 +0000
Message-ID: <164894.c1372201608@nixpkgs.nixlore.dev>
In-Reply-To: <164894@nixpkgs.nixlore.dev>
References: <164894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164894#issuecomment-1372201608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the PATH suffix is only used when `/run/wrappers` is not accessible, but the process has root permission to mount/umount, yes? Then `rclone` needs `fusermount` in the first place, rather than calling `mount(2)` directly? IIRC, the existence of `fusermount` (as an SUID binary) is to enable non-root users to mount/umount FUSE.

Probably on none nixos. If it is only true when the service is to much locked down then this should be removed again.
