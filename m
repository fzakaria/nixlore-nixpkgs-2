From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation Iso dropping into grub prompt on boot
Date: Fri, 21 May 2021 10:41:47 +0000
Message-ID: <123376.c845859525@nixpkgs.nixlore.dev>
In-Reply-To: <123376@nixpkgs.nixlore.dev>
References: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376#issuecomment-845859525
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... I was able to get GRUB to show me the graphical menu (`set root=hd0`, `set prefix=(hd0)/EFI/boot`, `normal`), but then I run into *another* bug where the screen freezes when I select an entry to boot. From the tests I did a while ago, it seemed to be caused by the font used in the graphical theme (`dejavu.pf2`) being too large for the text to fit on my screen.

Can anyone reproduce this?
