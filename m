From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Fri, 28 Aug 2020 09:58:14 +0000
Message-ID: <96432.c682439510@nixpkgs.nixlore.dev>
In-Reply-To: <96432@nixpkgs.nixlore.dev>
References: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432#issuecomment-682439510
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shadowrylander 

1. How did you install this?
2. Did you reboot? (and did you reboot into the correct generation?)
3. Did you upgrade your zpool?

On my machine I get
```console
$ modinfo zfs | grep ^version
version:        2.0.0-rc1
$ zfs --version
zfs-2.0.0-rc1
zfs-kmod-2.0.0-rc1
```
