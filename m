From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 does not boot with latest kernel from 21.05
Date: Mon, 31 Jan 2022 19:55:41 +0000
Message-ID: <142848.c1026151444@nixpkgs.nixlore.dev>
In-Reply-To: <142848@nixpkgs.nixlore.dev>
References: <142848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142848#issuecomment-1026151444
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @K900 does 21.05 (which is EOL now) have the patch?

Note that I have updated to 21.11 in the meantime.

> It's possible, @avdv, that you need to update the U-Boot install currently on your Raspberry Pi.

Sure, how should I go about this?!

edit:

Thank you @samueldr - I downloaded the u-boot.bin file from this Hydra job: https://hydra.nixos.org/build/165287839 and put it onto the `FIRMWARE` partition of the SD card replacing the `u-boot-rpi3.bin` file. Now I can boot kernel 5.10.90 successfully, although it shows some other errors I still need to investigate but it gets to the login eventually.
