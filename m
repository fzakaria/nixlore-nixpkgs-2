From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.secrets omits key file and fails during initial installation
Date: Thu, 03 Feb 2022 14:03:31 +0000
Message-ID: <157989.c1029022155@nixpkgs.nixlore.dev>
In-Reply-To: <157989@nixpkgs.nixlore.dev>
References: <157989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157989#issuecomment-1029022155
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I specifically installed an encrypted root on zfs system with [this article](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS/3-optional-configuration.html#encrypt-boot-pool).  GRUB will decrypt disk on boot and initrd will re-decrypt disk partitions and swap with the keys embedded here.
