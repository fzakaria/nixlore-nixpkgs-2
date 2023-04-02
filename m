From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: don't assume virtio0 is using local-lvm storage
Date: Sun, 02 Apr 2023 10:25:16 +0000
Message-ID: <224171.c1493290793@nixpkgs.nixlore.dev>
In-Reply-To: <224171@nixpkgs.nixlore.dev>
References: <224171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224171#issuecomment-1493290793
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this patch is definitely worth applying. If you know for sure that you're building the image for a target that only has zfs or xfs, this will make restoring the backup a little more convenient.
