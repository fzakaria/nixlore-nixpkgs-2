From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Tue, 15 Aug 2023 02:43:51 +0000
Message-ID: <231118.c1678351473@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#issuecomment-1678351473
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

excellent work, @savyajha!

> There's three ways in which this could be dealt with. One, we can simply patch that test out because it's failing due to a very random quirk which seems to be within the bounds of expected behaviour. Two, we could patch that test with the values we get and then run it anyway. Three, we report this to the upstream author and see what his response is.

I would prefer the third way.
The author should not want to test whether a particular shortest path is chosen from multiple shortest paths.
It could be replaced by another test that would be more appropriate, i.e., checking the existence of the shortest path that satisfies the condition or checking that a known path is included in the multiple shortest paths.
If it takes a long time to respond, it is better to skip the test.
