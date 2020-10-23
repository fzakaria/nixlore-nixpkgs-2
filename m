From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-build-vms: use `pkgs.qemu` for virtualisation
Date: Fri, 23 Oct 2020 21:17:05 +0000
Message-ID: <101473.c715594184@nixpkgs.nixlore.dev>
In-Reply-To: <101473@nixpkgs.nixlore.dev>
References: <101473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101473#issuecomment-715594184
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've a workable solution: https://github.com/andir/nixpkgs/tree/nixos-build-vms-qemu

I didn't want to push it to this branch (just yet) as this change here can go in as is. I'd like to get some feedback on my additional proposed changes if things then work as expected with your use-case (and with -A `driverInteractive`)
