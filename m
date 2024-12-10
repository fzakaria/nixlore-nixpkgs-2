From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard-networkd: init
Date: Tue, 10 Dec 2024 16:20:31 +0000
Message-ID: <259092.c2532198165@nixpkgs.nixlore.dev>
In-Reply-To: <259092@nixpkgs.nixlore.dev>
References: <259092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259092#issuecomment-2532198165
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'll add credentials support. It wasn't in the original PR since networkd only added credential support for Wireguard recently.

I'd prefer this over a `stateVersion` check. But if this is causing trouble in the meantime, we can default `networking.wireguard.useNetworkd` to `false` until it's ready to be enabled by default.
