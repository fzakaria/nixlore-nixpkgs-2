From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: Fail on boot due to `zfs` mount point being non-empty
Date: Fri, 31 Mar 2023 06:03:01 +0000
Message-ID: <212762.c1491344854@nixpkgs.nixlore.dev>
In-Reply-To: <212762@nixpkgs.nixlore.dev>
References: <212762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212762#issuecomment-1491344854
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I seem to be unable to reproduce this issue with [Root on ZFS](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html) guide. That guide uses a separate dataset for `/home` and mounts it with legacy mount point in configuration.nix.

As I understand it, this issue is not a problem if you use `/home` (or other similar directory `systemd` uses) as a legacy mount point. In good guides and documentation this should be mentioned to avoid this issue as was done in the guide you linked.
