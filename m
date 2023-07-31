From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Mon, 31 Jul 2023 05:57:15 +0000
Message-ID: <241534.c1657694634@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1657694634
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noticing this discrepancy.

The NixOS wiki instructions on that page are from contributions written before the change, and have never been updated to remove those recommendations.

They do not work as expected. The NixOS wiki pages for the Raspberry Pi are outdated.

Note that the "current" Raspberry Pis have their own pages:

 - https://wiki.nixos.org/wiki/NixOS_on_ARM/Raspberry_Pi_3
 - https://wiki.nixos.org/wiki/NixOS_on_ARM/Raspberry_Pi_4

(If anyone else wanted to remove this all and make a note.)

I'll try going back to this, but I've been relatively busy recently.
