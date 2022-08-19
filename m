From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: unify initrd fstab generation logic with system fstab
Date: Fri, 19 Aug 2022 19:06:43 +0000
Message-ID: <186163.c1221012441@nixpkgs.nixlore.dev>
In-Reply-To: <186163@nixpkgs.nixlore.dev>
References: <186163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186163#issuecomment-1221012441
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an aside, can't we use `LABEL=${escape fs.label}` instead of `/dev/disk/by-label/${escape fs.label}`? I wonder if there's a practical reason to prefer one over the other. *(This comment is not a request for change; just something to think about)*
