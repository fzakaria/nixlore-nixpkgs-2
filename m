From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Wed, 12 Apr 2023 13:24:47 +0000
Message-ID: <225191.c1505273573@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1505273573
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suspect it would be very welcome by anyone wanting to build coreboot for their platform
> 
> You mean for platforms that have been removed in the latest coreboot version

Yep.

> Can you send me the nix expression you are using to build coreboot 4.11? I would be happy to help with making it build with a more recent gnat

I'm not using coreboot myself (atm, I have plans to convert my apu2 from openwrt to nix and would like to update coreboot at some point, not sure which version of coreboot it uses though). I was first interested in this work to enable osresearch/heads to use nixpkgs for their build environment, which wants to keep making use of coreboot's compiler build scripts which need gnat6 in order to compile gnat6.
