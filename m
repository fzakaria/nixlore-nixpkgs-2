From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 0.8.4 -> 0.8.5
Date: Fri, 27 Nov 2020 17:07:05 +0000
Message-ID: <99965.c734924114@nixpkgs.nixlore.dev>
In-Reply-To: <99965@nixpkgs.nixlore.dev>
References: <99965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99965#issuecomment-734924114
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since linuxPackages_latest is 5.9 now on 20.09, zfs is marked as broken:
`error: Package ‘zfs-kernel-0.8.4-5.9.11’ in /nix/store/lf9697rp18zdqb7hfcg3f1a0bi6ljr03-nixos-20.09.2076.ffb3aab257e/nixos/pkgs/os-specific/linux/zfs/default.nix:179 is marked as broken, refusing to evaluate.`

Should this be backported?
