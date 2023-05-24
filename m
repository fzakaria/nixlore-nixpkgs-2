From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: fix diskless VMs (round 2)
Date: Wed, 24 May 2023 21:52:59 +0000
Message-ID: <233847.c1561975190@nixpkgs.nixlore.dev>
In-Reply-To: <233847@nixpkgs.nixlore.dev>
References: <233847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233847#issuecomment-1561975190
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More and more, I feel like we should leverage filesystem labels to identify devices instead of relying on `/dev/vda`, `/dev/vda1` etc.

For VM tests, we could use the PCI location of the disk, because QEMU lets us set that.
