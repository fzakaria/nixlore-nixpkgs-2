From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nftables: Allow use with iptables
Date: Sun, 05 Sep 2021 03:14:23 +0000
Message-ID: <121517.c913078117@nixpkgs.nixlore.dev>
In-Reply-To: <121517@nixpkgs.nixlore.dev>
References: <121517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121517#issuecomment-913078117
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we migrated iptables (and its wrappers, like ferm) to the iptables-nft wrapper, could we get rid of the warning because we'd be using nftables either way?
