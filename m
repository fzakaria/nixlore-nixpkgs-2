From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: Can't mount SD card during boot [new model]
Date: Mon, 13 Sep 2021 20:27:26 +0000
Message-ID: <135828.c918549946@nixpkgs.nixlore.dev>
In-Reply-To: <135828@nixpkgs.nixlore.dev>
References: <135828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135828#issuecomment-918549946
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Now that I've read that forum post*...

> I think the problem is that the CM4, like newer Pi 4s, **has a BCM2711C0.**

Sounds like a hardware revision that isn't being accounted for in mainline, and maybe not even in the vendor kernel, and instead being handled entirely on their firmware? **UGH!**
