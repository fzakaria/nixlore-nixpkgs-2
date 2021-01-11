From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: still pulls in zfsStable when enableUnstable
Date: Mon, 11 Jan 2021 06:33:56 +0000
Message-ID: <109001.c757653601@nixpkgs.nixlore.dev>
In-Reply-To: <109001@nixpkgs.nixlore.dev>
References: <109001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109001#issuecomment-757653601
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old version of ZFS seems to be drawn into the closure by libvirt, Docker and GRUB on my machine.
