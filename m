From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Sat, 08 May 2021 17:47:06 +0000
Message-ID: <122130.c835445036@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-835445036
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is known that "board revision 1.4", introduced with the 8GB variant changes how USB works. This is why we can see an SD boot work, and USB does not work once booted in the Linux system. That is another issue to be investigated, but is nice having confirmation that on the equivalent setup with another board variant USB works in Linux.

* * *

> Attempting to boot with the USB stick however results in being stuck at the loading kernel screen forever:

This is pretty much expected, as required modules are not present in the built image; the PR adding them has been merged only yesterday. I probably should have stated in the initial post to wait a bit for testing "full" USB boot, or build your own images :smile:.
