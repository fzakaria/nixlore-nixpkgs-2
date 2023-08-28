From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Mon, 28 Aug 2023 17:21:42 +0000
Message-ID: <249388.c1696063891@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-1696063891
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same / similar issue on an RPi4 on 23.05, using the rpi4 kernel, on a ZFS root. Spent several hours trying to debug over the last couple of days.

Setting the watchdog reboot timer to 15s successfully forces a reboot (there an error about the 10m default), but clearly isn't the *right* way to go about it.
