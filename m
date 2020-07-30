From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: init at 5.7.10
Date: Thu, 30 Jul 2020 15:14:20 +0000
Message-ID: <94027.c666443755@nixpkgs.nixlore.dev>
In-Reply-To: <94027@nixpkgs.nixlore.dev>
References: <94027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94027#issuecomment-666443755
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had i3 and journald crash on me and executing anything but dmesg resulted in a segfault afterwards. Looking at the dmesg suggested that that might've been due to nGreedia's proprietary crap but it could also be an incompatibility introduced by Nixpkgs.

I've been using this kernel ever since the PR was opened, so I'd like to have at least one more Nvidia (and preferably also ZFS) user test this for a few days before we merge.
