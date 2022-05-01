From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 01 May 2022 21:19:42 +0000
Message-ID: <161788.c1114339564@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1114339564
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in the tests I've done both seem to work fine

yes, both work! the issue is with

`Boot0004* Samsung SSD 970 EVO Plus 1TB	BBS(HD,,0x0)..BO`

which tries to boot the same system as

`Boot0003* Samsung SSD 850 EVO 500GB	BBS(HD,,0x0)..BO` ???

but that's a completely different disk that has grub installed and works
