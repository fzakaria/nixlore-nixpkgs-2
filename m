From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add ipset runtime dependency
Date: Mon, 06 Jun 2022 19:47:07 +0000
Message-ID: <176520.c1147842588@nixpkgs.nixlore.dev>
In-Reply-To: <176520@nixpkgs.nixlore.dev>
References: <176520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176520#issuecomment-1147842588
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ipset no longer works with our firewall. NixOS uses now nftables with an iptables compatibility layer. https://wiki.nftables.org/wiki-nftables/index.php/Moving_from_ipset_to_nftables
