From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Fri, 12 May 2023 18:20:00 +0000
Message-ID: <222536.c1546116076@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1546116076
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great to see some movement on this module! It definitely deserves some love!

This changes drastically the scope of tihs NixOS module. We now need to track upstream configuration file options directly in here. That's fine, I don't want to block that change provided people are willing to maintain that on the long run. 

I personally do not have the bandwidth to do so. I only use this module on my home access point. Wifi card that I refresh twice a decade at most.

I'm afraid it'd be hard to move back to something more barebones when we'll adopt this without breaking live setups if we end up lacking ~man~people-power at some point (like we already do).

~@oddlama do you plan to maintain that on the long run? If so, could you consider adding yourself as a maintainer of this NixOS module?~

Duh, you already did :heart: ! I misread the diffs :)
