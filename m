From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: don't assume virtio0 is using local-lvm storage
Date: Sat, 01 Apr 2023 16:22:18 +0000
Message-ID: <224171.c1493037370@nixpkgs.nixlore.dev>
In-Reply-To: <224171@nixpkgs.nixlore.dev>
References: <224171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224171#issuecomment-1493037370
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried restoring a backup without this patch on a node with ZFS storage. The `local-lvm` line in the config file doesn't seem to cause any issues. I agree that this change ought to be merged anyway, but are you running into any issues that this patch fixes?
