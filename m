From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since 20.09(?) Pulseaudio in KDE Plasma really hard to use with Bluetooth: need to kill pulseaudio, unmute, and since recently high fidelity output not available anymore
Date: Wed, 06 Dec 2023 15:14:12 +0000
Message-ID: <123784.c1843088829@nixpkgs.nixlore.dev>
In-Reply-To: <123784@nixpkgs.nixlore.dev>
References: <123784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123784#issuecomment-1843088829
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started having similar issues after switch from 23.05 to 23.10

everything worked fine on 23.05, but after switch - pulseaudio just sometimes won't detect bluetooth headset. Bluetooth pairing works fine, but pulseaudio just does nothing.
it is a laptop, so i can put it to sleep and wake it, after that behaviour would change to one of 3 possible states, and that state will persist until another sleep-wake procedure or reboot:
1) as before, pulseaudio ignores bt device
2) pulseaudio recognizes device in low quality mode with mic
3) pulseaudio recognizes device as normal high quality device

sometimes pulseaudio crashes once after sleep-wake before changing "mode", but other than that I don't see any errors in logs
