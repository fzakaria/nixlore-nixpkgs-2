From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] [20.09] Staging next
Date: Fri, 29 Jan 2021 18:19:26 +0000
Message-ID: <111020.c769968240@nixpkgs.nixlore.dev>
In-Reply-To: <111020@nixpkgs.nixlore.dev>
References: <111020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111020#issuecomment-769968240
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZFS does not yet work.

```
$ nix-build -A linuxPackages.zfs
[...]
substitute(): ERROR: file './module/zfs/zfs_ctldir.c' does not exist
builder for '/nix/store/5wsjzfkyrqz7r3lmmq0ywwvybnfyzh2k-zfs-kernel-2.0.1-5.4.93.drv' failed with exit code 1
```
