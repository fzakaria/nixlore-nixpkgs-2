From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nftables: Allow use with iptables
Date: Sun, 05 Sep 2021 01:33:24 +0000
Message-ID: <121517.r746605317@nixpkgs.nixlore.dev>
In-Reply-To: <121517@nixpkgs.nixlore.dev>
References: <121517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121517#pullrequestreview-746605317
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR fixes a pretty annoying problem for me (can't adjust firewall rules after tailscale comes up). I think @andir raises a valid point insofar as the wider nixos configuration ecosystem makes some baked-in assumptions about the type of firewall that's in place... but it really shouldn't be up to this PR to fix all of them, IMHO.

Reviewed-by: antifuchs <antifuchs@users.noreply.github.com>
