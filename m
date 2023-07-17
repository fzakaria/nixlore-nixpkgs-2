From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-bin: 0.5.3 -> 0.5.4; follow upstream on platforms
Date: Mon, 17 Jul 2023 15:42:00 +0000
Message-ID: <243827.c1638400622@nixpkgs.nixlore.dev>
In-Reply-To: <243827@nixpkgs.nixlore.dev>
References: <243827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243827#issuecomment-1638400622
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given the context, I'd want both bin and source available, though; not sure if it is easy to test them against each other.

The PR actually uses the upstream tests, which compares TLS handshakes/fingerprints from tcpdump packet captures

I'm not sure testing against the binary release would have any benefits compared to that (I'm not sure if you're just wanting to test TLS fingerprints, which is already done, or if you're meaning you want to test something else too)

> I did check that there are some relatively recent PR reviews before doing a mention, so I decided that at least trying to attract maintainer attention is better than not…

Oh yeah absolutely! I imagine they may have actually just missed the invite and need a new one

I was going to give them a few days to chime in on the PR and just review it myself if they're too busy right now
