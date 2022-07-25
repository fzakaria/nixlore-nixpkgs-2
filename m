From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable udevSupport in SDL
Date: Mon, 25 Jul 2022 16:35:52 +0000
Message-ID: <182558.c1194327735@nixpkgs.nixlore.dev>
In-Reply-To: <182558@nixpkgs.nixlore.dev>
References: <182558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182558#issuecomment-1194327735
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> odes supported by my 8BitDo Pro 2 and all worked except the Nintendo Switch mode, which also doesn’t work

I also own an 8BitDo Pro 2  and it works well in switch mode via Bluetooth but without motion (that's the issue I'm facing) and yuzu on other systems that use udev work fine (my laptop with manjaro) with motion.
Try setting   `hardware.steam-hardware.enable = true;` in your nixos config and that should make the switch mode work (again, without motion).
I will try forcing the SDL override and come back if I make it work.
