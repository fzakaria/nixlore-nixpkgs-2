From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Sat, 29 May 2021 17:29:22 +0000
Message-ID: <115652.c850869276@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-850869276
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this issue.

The overlay proposed in the original post solves the problem for me, but #122583 doesn't. As firmware-linux-nonfree 2021-05-11 contains [the fix](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=58825f74eb0156822065c449a770644a69044d88) mentioned by @kwohlfahrt, it probably doesn't solve the issue?

Also tested current `main` branch of linux-firmware `f8462923ed8fc874f770b8c6dfad49d39b381f14` and it doesn't fix the issue as well.

Edit: oops just noticed that basically everything I said was already reported, sorry.
