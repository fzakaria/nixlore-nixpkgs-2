From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd_image_raspberrypi4: Remove, as planned initially
Date: Sun, 09 May 2021 02:45:57 +0000
Message-ID: <121834.c835642526@nixpkgs.nixlore.dev>
In-Reply-To: <121834@nixpkgs.nixlore.dev>
References: <121834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121834#issuecomment-835642526
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While not related to *USB boot*, it looks like on rev 1.4 (e.g. the 8GB variant) the EEPROM may need to be updated fully for USB to work on the booted (from SD) system.

@bbqsrc updating the EEPROM firmware I assume should fix the issue when booting from SD and wanting to use a USB keyboard. Though maybe it *also* requires a fresh enough image with the modules PR merged.
