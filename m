From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Fri, 19 May 2023 17:27:44 +0000
Message-ID: <222536.c1555006323@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1555006323
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bssid deduction for multiple bss

Or, hear me out, generate random BSSIDs each time the service start, similarly to what we do for IPv6 addresses.
This prevents your AP from being (trivially) tracked by location services such as [this](https://support.google.com/maps/answer/1725632?hl=en) or [this](https://security.stackexchange.com/questions/95426/how-to-protect-a-wifi-network-from-microsoft-wifi-sense) without having to name your network `myssid_optout_nomap`, which is ridiculous.
