From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: unify initrd fstab generation logic with system fstab
Date: Fri, 12 Aug 2022 00:31:00 +0000
Message-ID: <186163.c1212618093@nixpkgs.nixlore.dev>
In-Reply-To: <186163@nixpkgs.nixlore.dev>
References: <186163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186163#issuecomment-1212618093
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can copy the complete implementation over from https://github.com/NixOS/nixpkgs/blob/6b13dd0e9e7e0097bf796394386f0e88c33b172e/nixos/modules/tasks/filesystems.nix#L280 and fix this once and for all.
