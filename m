From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS boot support is broken for Virtio drives with unassigned serial numbers
Date: Wed, 22 Mar 2023 08:04:53 +0000
Message-ID: <156897.c1479070277@nixpkgs.nixlore.dev>
In-Reply-To: <156897@nixpkgs.nixlore.dev>
References: <156897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156897#issuecomment-1479070277
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a configurable behavior via `boot.zfs.devNodes`.  Just remember to set it correctly before `nixos-install`.  Or you can also use an [Root on ZFS guide](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html).
