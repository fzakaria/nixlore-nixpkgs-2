From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: 1.30.4 -> 1.32.4
Date: Sun, 18 Jul 2021 19:02:04 +0000
Message-ID: <127461.c882102760@nixpkgs.nixlore.dev>
In-Reply-To: <127461@nixpkgs.nixlore.dev>
References: <127461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127461#issuecomment-882102760
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised that defaulting to any one firewall backend here (even if in principle unlikely to cause breakage, afaiu) was a bad idea, and so now instead this change is set by the module, with iptables/nftables being set based on what module is enabled.
