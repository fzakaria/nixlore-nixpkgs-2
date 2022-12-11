From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 11.5.8 -> 12.0.3
Date: Sun, 11 Dec 2022 02:57:32 +0000
Message-ID: <205463.c1345442140@nixpkgs.nixlore.dev>
In-Reply-To: <205463@nixpkgs.nixlore.dev>
References: <205463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1345442140
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experience an issue: on the first start after the previous/old TBB has been run, the new TBB starts just fine. But when I restart the new TBB again, it fails to connect to Tor and shows the all-red error page. This seems repeatable, i.e. I restarted a dozen times and never succeeded to connect to Tor. However, when I start the previous version, close it, then start the new TBB version, it works again for a single time.
