From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wg-quick: use nftables if enabled
Date: Mon, 26 Dec 2022 11:04:39 +0000
Message-ID: <195945.c1365090512@nixpkgs.nixlore.dev>
In-Reply-To: <195945@nixpkgs.nixlore.dev>
References: <195945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195945#issuecomment-1365090512
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, it looks like iptables still works if nftables is enabled, so i can't get the test to fail on master. @duament any thoughts?

iptables-nft is expected to work with native nftables.

To disable iptables-nft, try blacklisting the `nft_compat` kernel module?
