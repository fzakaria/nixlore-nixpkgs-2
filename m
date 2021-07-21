From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: 1.30.4 -> 1.32.4
Date: Wed, 21 Jul 2021 14:51:14 +0000
Message-ID: <127461.c884252318@nixpkgs.nixlore.dev>
In-Reply-To: <127461@nixpkgs.nixlore.dev>
References: <127461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127461#issuecomment-884252318
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is fine but I am not fully sure on the module option and if this will cause many regressions or none at all.

The only likely potential fallout to the change is for people who were using `nftables` already, were relying on the NAT related features in NetworkManager, and they were configuring the rules entirely by hand.

For most people this will be a no-op, I imagine there are very few people, if any, who will hit this.
