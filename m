From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Thu, 06 Apr 2023 04:09:54 +0000
Message-ID: <167181.c1498464713@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1498464713
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to try switching the SD card to a RPi4 w/ 8GB ram to see if I can get a build on that.

Same SD card works fine on the RPi4, seems to peak out at about ~735MB of ram usage during the build...  *maybe* enabling zram could help with the swapping on Pi02w, but as it is the Pi02w only has 512MB of ram and I guess disk swap is too slow.
