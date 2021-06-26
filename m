From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-20.09] imagemagick7: 7.1.0-1 -> 7.1.0-2
Date: Sat, 26 Jun 2021 17:18:21 +0000
Message-ID: <128211.c869032273@nixpkgs.nixlore.dev>
In-Reply-To: <128211@nixpkgs.nixlore.dev>
References: <128211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128211#issuecomment-869032273
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle That seems unfortunate, though I don't know which commit you are talking about specifically from looking at the commit messages.

My primary motivation for backporting every single IM release is, that upstreams communication regarding security incidents is horrible to say the least. There is no trivial way to recognize a security release as such, as they don't mention any CVE numbers in commit messages nor release notes. About half of the commit messages is even empty. I'm afraid bearing the risk of regressions as the one you found is lighter than to not update IM on stable at all.
