From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: workaround networkd timing issue to bring up wlan bridge correctly
Date: Sat, 18 Sep 2021 08:52:00 +0000
Message-ID: <138348.c922243427@nixpkgs.nixlore.dev>
In-Reply-To: <138348@nixpkgs.nixlore.dev>
References: <138348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138348#issuecomment-922243427
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this issue should be properly fixed in networkd, rather than here. I'm more interested in whether the same issue happens when using the `nework-interfaces-scripted` variant of a network bridge, which is NixOS specific.

Can you share some snippet of you network configuration so I can try this out?
