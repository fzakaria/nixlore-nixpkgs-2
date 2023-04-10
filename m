From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtl8821cu does not build on nixos-22.11
Date: Mon, 10 Apr 2023 12:30:32 +0000
Message-ID: <225404.c1501763318@nixpkgs.nixlore.dev>
In-Reply-To: <225404@nixpkgs.nixlore.dev>
References: <225404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225404#issuecomment-1501763318
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it doesn't build, have you checked if your adapter works without this module? (Especially if you began using your OS installation before 6.2 release). Support for USB devices in rtw88 was merged into Linux 6.2.

However I'm not sure if rtw88 supports EJECTing these weird adapters which act as a USB drive with a driver installer so try doing this too: https://github.com/surfaceflinger/nixos-config/blob/master/nixos/hosts/blahaj/default.nix#L52

(ofc make sure vendor/product id match whatever you have in lsusb :))
