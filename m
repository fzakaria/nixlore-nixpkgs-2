From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd_image_raspberrypi4: Remove, as planned initially
Date: Sat, 08 May 2021 17:40:09 +0000
Message-ID: <121834.c835442320@nixpkgs.nixlore.dev>
In-Reply-To: <121834@nixpkgs.nixlore.dev>
References: <121834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121834#issuecomment-835442320
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I hear from that that you don't have an/another USB keyboard, and wanted to test USB?

Anyway, this will matter according to the board revision in use. Sadly I bought early, so I have the earliest board revisions. I don't know if the rev 1.4 is used on anything else than the 8GB variants.

I also might have been too hasty in dismissing the eeprom upgrade. I still haven't found conclusive description of *where* the VLSI firmware lives. U-Boot's implementation seems to imply that the *videocore* firmware handles *passing along* the firmware. It seems like U-Boot does not handle the firmware file at any point in time.

This could mean that either the main EEPROM, or other firmware files on the firmware partition, are used for this purpose.
