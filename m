From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Fri, 12 May 2023 18:52:49 +0000
Message-ID: <222536.c1546148012@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1546148012
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This changes drastically the scope of tihs NixOS module. We now need to track upstream configuration file options directly in here. That's fine, I don't want to block that change provided people are willing to maintain that on the long run.

It does. But we only really need to track the options that have now been integrated into this module. I will do that of course, but history suggests for better or for worse that the existing options will never be touched in a meaningful way ever again by hostapd. Other then that, there is no inherent need to track future options per se - so probably just some minor convenience updates to support WiFi 6E and WiFi 7 without requiring `extraConfig`.

> I personally do not have the bandwidth to do so. I only use this module on my home access point. Wifi card that I refresh twice a decade at most.

No need to :) I'm mainly interested in general feedback
 
> I'm afraid it'd be hard to move back to something more barebones when we'll adopt this without breaking live setups if we end up lacking ~man~people-power at some point (like we already do).

All I can say is that I do plan to maintain this myself as good as I can.
