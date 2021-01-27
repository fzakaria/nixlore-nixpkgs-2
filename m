From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptopp: 8.2.0 -> 8.4.0
Date: Wed, 27 Jan 2021 13:15:47 +0000
Message-ID: <110555.c768277887@nixpkgs.nixlore.dev>
In-Reply-To: <110555@nixpkgs.nixlore.dev>
References: <110555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110555#issuecomment-768277887
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse Are you sure that this fixes CVE-2019-14318? The [release notes](https://github.com/weidai11/cryptopp/releases/tag/CRYPTOPP_8_4_0) and this [comment](https://github.com/weidai11/cryptopp/issues/994#issuecomment-752389621) read like the vuln was actually reintroduced in 8.4.0, which might be still better as before, according to the commiter.

I guess its still good to have the newest version on unstable, I'll just vouch to revert the backport then, as it also broke a few packages.

Also pinging the maintainer here: @c0bw3b
