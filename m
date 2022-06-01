From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Wed, 01 Jun 2022 00:33:00 +0000
Message-ID: <168092.c1142869604@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1142869604
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it does automatic iptables/nftables manipulation, it would be important to check if it create rules that are compatible with the existing nixos firewall. Tailscale does it well and no conflicts.
