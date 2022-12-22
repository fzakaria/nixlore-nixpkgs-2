From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Thu, 22 Dec 2022 19:29:45 +0000
Message-ID: <206915.c1363268979@nixpkgs.nixlore.dev>
In-Reply-To: <206915@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#issuecomment-1363268979
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a ~ 0.5% performance¹ cost that we don't get back until we remove this attribute again.

I'd be more inclined to approve of this if it didn't impose a cost on everyone. Can this feature be rephrased as a utility function instead of an extra attribute that appears everywhere, but is rarely used?

¹ performance: Based on memory cost, which is a decent proxy for runtime performance as well; or at least a better measure that the cpu time in the performance report, which is very noisy.
