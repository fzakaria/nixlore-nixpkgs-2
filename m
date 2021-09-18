From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 18 Sep 2021 13:03:39 +0000
Message-ID: <130441.c922273616@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922273616
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I was under the impression that it was “in principle working”, because at least on release-20.05, https://github.com/NixOS/nixpkgs/commit/35192bf8c4151c57aa6d37064ffeeee5510ce397 was all that’s needed to get it working :-) (see master branch of https://github.com/dfinity/ic-hs if you are unsure). But since that was still one patch extra, your impression wasn’t wrong, and so #129289 surely was an appreciated improvement! Not sure why integer-simple worked at some point in the past, but not after your improvements.
