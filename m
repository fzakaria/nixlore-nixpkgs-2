From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: fix initrd-fstab generation for bind mounts
Date: Thu, 04 Aug 2022 02:40:11 +0000
Message-ID: <185089.c1204690165@nixpkgs.nixlore.dev>
In-Reply-To: <185089@nixpkgs.nixlore.dev>
References: <185089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185089#issuecomment-1204690165
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. For reference, here's how the scripted initrd does it: 

https://github.com/NixOS/nixpkgs/blob/d3fc75cb6c45d8a2fd41873dab367490824843c7/nixos/modules/system/boot/stage-1-init.sh#L512-L532

The way it's done in this PR is probably better, right?
