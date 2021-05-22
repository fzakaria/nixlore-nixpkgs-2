From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since 20.09(?) Pulseaudio in KDE Plasma really hard to use with Bluetooth: need to kill pulseaudio, unmute, and since recently high fidelity output not available anymore
Date: Sat, 22 May 2021 16:57:00 +0000
Message-ID: <123784.c846435477@nixpkgs.nixlore.dev>
In-Reply-To: <123784@nixpkgs.nixlore.dev>
References: <123784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123784#issuecomment-846435477
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For bluetooth to work somewhat decently with pulseaudio you AFAIK need a separate daemon that handles the bluetooth headphone protocol: `hardware.bluetooth.hsphfpd.enable = true;`

With pipewire this Just Works since it has the same functionality built into its pipewire-pulse module.
