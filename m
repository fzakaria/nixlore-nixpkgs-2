From: "datsfilipe" <datsfilipe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtl8821cu does not build on nixos-22.11
Date: Thu, 11 Apr 2024 04:26:47 +0000
Message-ID: <225404.c2048905644@nixpkgs.nixlore.dev>
In-Reply-To: <225404@nixpkgs.nixlore.dev>
References: <225404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225404#issuecomment-2048905644
X-GitHub-Login: datsfilipe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It (`rtl8821cu`) still doesn't build on latest kernel versions, Idk why. I'm using `linuxPackages_6_6` in order to use it.

`rtw88_8821cu` on latest kernel version seems too unstable. Got to see a lot of errors using `jornalctl -fe`, e.g.: `rtw88 timed out to flush queue 2` or something like that. The connection goes on and off too frequently to be able to use. I couldn't find a fix for my case at least.
