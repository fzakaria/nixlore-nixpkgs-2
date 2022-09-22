From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.18.1.0 -> 0.18.1.1
Date: Thu, 22 Sep 2022 11:36:28 +0000
Message-ID: <192329.c1254900528@nixpkgs.nixlore.dev>
In-Reply-To: <192329@nixpkgs.nixlore.dev>
References: <192329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192329#issuecomment-1254900528
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about this before: yes, it's possible to write some basic checks like starting the node, client and connecting to the RPC endpoint. That would still be useful, but the real world problems tends to be more synchronization issues between node-mainnet or node-wallet, and you need an internet connection for this.
