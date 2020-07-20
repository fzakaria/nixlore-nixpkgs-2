From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS Module for linux-surface kernel, or ZFS-DKMS Package
Date: Mon, 20 Jul 2020 04:56:51 +0000
Message-ID: <93504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93504
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
I am currently attempting to use NixOS on my Surface Book 2 via an external SSD and a partition on the internal SSD; the kernel I am attempting to use is the `linux-surface` kernel, with the original by [`jakeday`](https://github.com/jakeday/linux-surface), and a more up-to-date version maintained by the [`linux-surface`](https://github.com/linux-surface/linux-surface) group. A module for the kernel is maintained by [`anthe`](https://github.com/anthe/nixos-surface); however, there is neither a version of the ZFS kernel module built for this specific kernel, nor a `zfs-dkms` package (a `dkms` package doesn't exist in the repositories, either.)

Would it therefore be possible to either build a package for the ZFS module against this particular kernel, or point me towards some resources via which I could build my own package?

**Metadata**

* homepage URL: [`zfsonlinux`](https://zfsonlinux.org/)
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93504
