From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenSSH HPN: Update sha256 checksum of the distribution file
Date: Tue, 24 Nov 2020 12:58:16 +0000
Message-ID: <104568.c732957542@nixpkgs.nixlore.dev>
In-Reply-To: <104568@nixpkgs.nixlore.dev>
References: <104568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104568#issuecomment-732957542
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this is a duplicate of #103803. Sorry I didn't notice earlier.

No problems. It seems I failed to search too. Sorry about that.

> 
> Did you benchmark the difference between regular ssh and hpn?

I didn't benchmark (or record results) systematically, but at least when I started using couple of years ago, I found it better over high latency links (> 200ms RTT in my case), so I stuck with it.
