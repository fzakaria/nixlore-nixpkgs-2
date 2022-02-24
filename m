From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update Raspberry Pi packages
Date: Thu, 24 Feb 2022 20:00:53 +0000
Message-ID: <156005.c1050213802@nixpkgs.nixlore.dev>
In-Reply-To: <156005@nixpkgs.nixlore.dev>
References: <156005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156005#issuecomment-1050213802
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I own a Raspberry Pi 4 B and a Raspberry Pi Zero 2 W. I have built an sdcard image for them with this two expressions:

- Raspberry Pi 4B: https://gist.github.com/ereslibre/594494ef4403b0e534726308f34f49a9
- Raspberry Pi Zero 2W: https://gist.github.com/ereslibre/6aee16b55f785837f53849b33382a78b

Both generated an `zst` under `sd-image`. Flashed them to sdcards and booted in the right machine.

I can confirm both machines booted fine. I have not done more thorough tests, but I plan to use this images from now on.

Let me know if you want me to do any other tests, or if you want me to streamline some nix expression I have pasted here for you to gather more information.
