From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Fri, 21 Oct 2022 23:34:24 +0000
Message-ID: <123725.c1287534570@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1287534570
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `btattach` a requirement to get the Pi 4B's Bluetooth working (once everything is configured properly)? If so, would it make sense to "fix" this in [nixos-hardawre](https://github.com/NixOS/nixos-hardware/tree/master/raspberry-pi/4) with [some combination of udev rules and systemd services](https://unix.stackexchange.com/questions/309219/how-to-enable-bluetooth-automatically-at-boot-for-recent-intel-and-broadcom-ch) to start `btattach` automatically?
