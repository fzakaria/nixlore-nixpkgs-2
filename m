From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: 4.19.118 -> 5.4.61
Date: Sun, 13 Sep 2020 04:38:17 +0000
Message-ID: <97732.c691610976@nixpkgs.nixlore.dev>
In-Reply-To: <97732@nixpkgs.nixlore.dev>
References: <97732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97732#issuecomment-691610976
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This brings rpi in line with default for mainline NixOS.

This shouldn't be a goal in itself.

The goal with this vendor kernel should be to *stay compatible with the vendor's ecosystem*.

Last time I looked into that it wasn't clear what was up with the 5.4 branch. It was still unsupported.

Since then this was posted:

 * https://www.raspberrypi.org/forums/viewtopic.php?t=269769

So it looks like this is *their* way forward with their custom kernel.

* * *

@doronbehar Since this is not exactly the mainline kernel, but still the foundation's fork, I don't know if that holds true. I would assume that since they are updating to it wholesale in Raspberry Pi OS that it should support their previous hardware too.

I won't be set to test this just now, but for the record, if this ends up not being the case we'll have to make this an option where Raspberry Pi 0 through 2 get the older branch, while 3 through 4 gets the newer branch.

* * *

Currently building with #97883
