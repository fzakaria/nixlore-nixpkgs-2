From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME Combination of rate limit and "account not registered"
Date: Mon, 14 Dec 2020 19:18:08 +0000
Message-ID: <106565.c744653739@nixpkgs.nixlore.dev>
In-Reply-To: <106565@nixpkgs.nixlore.dev>
References: <106565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106565#issuecomment-744653739
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a test in that PR which runs 3 certs, with 2 of them containing a preStart script to ensure the account data already exists. Given that it passes, I'd safely say your issue will be resolved.
