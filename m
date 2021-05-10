From: "fuzzypixelz" <fuzzypixelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: fix x86_64-linux build
Date: Mon, 10 May 2021 12:13:10 +0000
Message-ID: <122414.c836621969@nixpkgs.nixlore.dev>
In-Reply-To: <122414@nixpkgs.nixlore.dev>
References: <122414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122414#issuecomment-836621969
X-GitHub-Login: fuzzypixelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@austinbutler Thanks for your review, apparently `nix-prefetch-url` doesn't give the correct hash of the patches since I got different results running `sha256sum` on a download.

@dali99 I think that would be better for the maintainers in the short run. However, I think the fork does more than just fix the build errors (and most of these fixes are available at the master brach, another good options IMHO). So I think it would be very sneaky to fork the package from under an unsuspercting user :^). Maybe we could have a seperate package? What's more, the main repo is awaiting a new [major](https://github.com/Aegisub/Aegisub/issues/214) branch (albeit very slow moving AFAICT).

@kini Thanks for the tip! I did amend the commit.
