From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd_image_raspberrypi4: Remove, as planned initially
Date: Fri, 07 May 2021 21:30:47 +0000
Message-ID: <121834.c834793677@nixpkgs.nixlore.dev>
In-Reply-To: <121834@nixpkgs.nixlore.dev>
References: <121834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121834#issuecomment-834793677
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know what is the expectation here. I know there is a firmware that needs to be present for USB to work. I don't know how that differs on the 8GB variant. And I don't know how you should have it updated.

@bbqsrc can you try doing a dirty thing, and install an up-to-date Raspberry Pi OS and update your EEPROM?

https://www.raspberrypi.org/documentation/hardware/raspberrypi/booteeprom.md

But first, **important** figure out your current EEPROM version and take note of it!

If it fixes it, that shows that *something* has to be done, and kind of further supports my point about firmware updates that should be handled out of band... I'm not sure what a good robust solution for that would be.
