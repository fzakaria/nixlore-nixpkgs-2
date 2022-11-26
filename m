From: "FossPrime" <FossPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HiDPI support in Steam
Date: Sat, 26 Nov 2022 04:43:55 +0000
Message-ID: <133715.c1327979619@nixpkgs.nixlore.dev>
In-Reply-To: <133715@nixpkgs.nixlore.dev>
References: <133715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133715#issuecomment-1327979619
X-GitHub-Login: FossPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is specially problematic in NixOS.

Normally we could edit the .desktop file and call it a day. In NIxOS those are mounted read-only, so `/run/current-system/sw/share/applications/steam.desktop` cannot be modified or removed.

All the suggestions in https://github.com/ValveSoftware/steam-for-linux/issues/5460 will not work on steam OS.

Setting GDK_SCALE=2 globally makes some apps like Chrome, 4X size.

- OS: 22.11 Gnome
