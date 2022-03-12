From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: update rl-2111 w.r.t. iptables-nft migration
Date: Sat, 12 Mar 2022 09:17:11 +0000
Message-ID: <163454.c1065848267@nixpkgs.nixlore.dev>
In-Reply-To: <163454@nixpkgs.nixlore.dev>
References: <163454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163454#issuecomment-1065848267
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should these notes be reported for 22.05 too?
> After all it may take more than one release for users to realise there is an iptables -> nftables transition and adapt their custom fw rules.

I think having it in the 21.11 release notes only is fine. This isn't a change that happened before the 22.05 release.

I would like to do more firewall-related refactrorings (see https://github.com/NixOS/nixpkgs/issues/161428), but I'm not sure if it'll be in time before the 22.05 feature freeze.
