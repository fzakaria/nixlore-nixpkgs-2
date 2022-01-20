From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 does not boot with latest kernel from 21.05
Date: Thu, 20 Jan 2022 13:11:03 +0000
Message-ID: <142848.c1017490926@nixpkgs.nixlore.dev>
In-Reply-To: <142848@nixpkgs.nixlore.dev>
References: <142848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142848#issuecomment-1017490926
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I tried to get NixOS up and running on an Raspberry PI 3 B+ yesterday and wasn't successful.

After flashing the image (tried both `dd` and the Raspberry Pi Imager application), I got stuck on the rainbow screen and the green LED flashes repeatedly 7 times in a row. According to [this page](https://elinux.org/R-Pi_Troubleshooting#Green_LED_blinks_in_a_specific_pattern), this indicates the the kernel image fails to load.

Both of these resulted in the behaviour described:

- `nixos-sd-image-21.11.335376.610d4ea2750-aarch64-linux.img`
- `nixos-sd-image-22.05pre345062.b889981f3fc-aarch64-linux.img`

Using the official distro, the device boots up nicely.

Not sure how to proceed with the debugging, hints appreciated (though it might take a couple of days until I find time to explore them).
