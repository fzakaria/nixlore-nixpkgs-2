From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: fix initrd-fstab generation for bind mounts
Date: Sun, 14 Aug 2022 06:05:41 +0000
Message-ID: <185089.c1214292147@nixpkgs.nixlore.dev>
In-Reply-To: <185089@nixpkgs.nixlore.dev>
References: <185089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185089#issuecomment-1214292147
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw it seems like this might actually be considered [a bug by the systemd folks](https://github.com/systemd/systemd/issues/6827). Though it appears there's been no activity to try and fix it aside from one person making some commits that don't seem to have made it into a PR even.
