From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Wed, 26 Jul 2023 17:04:47 +0000
Message-ID: <122993.c1652194514@nixpkgs.nixlore.dev>
In-Reply-To: <122993@nixpkgs.nixlore.dev>
References: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993#issuecomment-1652194514
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For GPIO, see if the commands from libgpiod work. Those use the new character device ABI (/dev/gpiochip0), which is the preferred way to do such things these days. If you can find a library for your language that uses that ABI, that would be best.

Not sure what this means but sounds like someone should document this as it seems like `libgpiod` is the way to go forwards. I was using rpio and ran in all sorts of bugs, started thinking that maybe raspberry Pi 4b is just not suitable for NixOS. Dunno if this still applies to the likes of orange Pi 5 plus though.
