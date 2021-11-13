From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88xxau-aircrack: fix build for linux 5.15
Date: Sat, 13 Nov 2021 21:44:45 +0000
Message-ID: <145697.c968140382@nixpkgs.nixlore.dev>
In-Reply-To: <145697@nixpkgs.nixlore.dev>
References: <145697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145697#issuecomment-968140382
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are quite a few of these out of tree wireless drivers that exhibit this problem. (due 5.15 kernel maintainers removing ipx for ever :-( )

https://hydra.nixos.org/build/157498591/nixlog/1

so all these drivers need bumping/patching too :-).

how do we handle older kernels like 5.10.x , or is a 'nixos release' always tied to a 'supported kernel'  and out of tree drivers need to follow the 'nixos release kernel version'????
