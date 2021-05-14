From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Fri, 14 May 2021 23:56:11 +0000
Message-ID: <122993.c841560069@nixpkgs.nixlore.dev>
In-Reply-To: <122993@nixpkgs.nixlore.dev>
References: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993#issuecomment-841560069
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave the rgpio and lgpio versions a quick try (thank your for the tip @joan2937) and the examples actually work. At least I could turn on my LED on the GPIO pins using the rgpiod daemon and the rgs commands. Without having a look at all the C code; why do they work? What are they doing differently than pigpio?
