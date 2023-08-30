From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.cfdyndns fails to apply IP with "Invalid format for X-Auth-Key header"
Date: Wed, 30 Aug 2023 22:09:58 +0000
Message-ID: <144030.c1699918050@nixpkgs.nixlore.dev>
In-Reply-To: <144030@nixpkgs.nixlore.dev>
References: <144030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144030#issuecomment-1699918050
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still swamped for a few weeks, but... looks like a simple `cargo update` got things building again, and my quick sanity test showed a successful DNS record update using `CLOUDFLARE_RECORDS` and `CLOUDFLARE_APITOKEN` using a User API Token. (see here, this README example is literal: https://github.com/colemickens/cfdyndns/commit/31d576a3700989fe7533081b238154289eab84e2#diff-b335630551682c19a781afebcf4d07bf978fb1f8ac04c6bf87428ed5106870f5)

also, see discussion here: https://github.com/colemickens/cfdyndns/issues/9#issuecomment-1699909846 ownership might change if someone else is interested in maintaining this. I don't use it and am not investing in Cloudflare related stuff at this time.

draft PR for the just released `v0.0.5`; draft since I'm unsure if there's a bigger issue at play:
https://github.com/NixOS/nixpkgs/pull/252450
