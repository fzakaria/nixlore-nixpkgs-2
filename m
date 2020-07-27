From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Mon, 27 Jul 2020 07:17:03 +0000
Message-ID: <93700.c664166138@nixpkgs.nixlore.dev>
In-Reply-To: <93700@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#issuecomment-664166138
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This dramatically increases the complexity of this module. Who is the maintainer? Are containers not an adequate way to run multiple instances of this service on the same machine?
> 
> @mmahut @prusnak is the added complexity "worth it"?

@aanderse It may look like it, but it's just a rewrite. In fact, everything will work out of box (as previously), all you have to do is name the instance and that's it. I've updated some of stuff I found not working properly but other than that, I kept it compatible with the original service (apart from the instance name).

There was no maintainer before, but it's a good point, I'll add myself.
