From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested Ceph package improvements
Date: Wed, 12 Jul 2023 15:51:44 +0000
Message-ID: <147801.c1632793397@nixpkgs.nixlore.dev>
In-Reply-To: <147801@nixpkgs.nixlore.dev>
References: <147801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-1632793397
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty new to nix but I can help since I have working ceph and cephfs Any safe operations on me.
> 
> Mounting with `mount.ceph` works as expected (thou no tests. Only successful remote files reading)
> 
> `sudo mount.ceph shared@.cephfs=/services/shared /mnt/cephtest -o conf=/tmp/ceph.conf`

In (at least privileged) containers throws error but mounts anyway
```
sh: line 1: modprobe: command not found
failed to load ceph kernel module (127)
```
