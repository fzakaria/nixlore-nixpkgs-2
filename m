From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] libspf2: Switch to a more supported upstream
Date: Sat, 19 Feb 2022 18:08:19 +0000
Message-ID: <160927.c1046074711@nixpkgs.nixlore.dev>
In-Reply-To: <160927@nixpkgs.nixlore.dev>
References: <160927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160927#issuecomment-1046074711
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems weird to ship a package still named `libspf2` with `meta.homepage` pointing to https://www.libspf2.org/ ... when it's actually a different code (I don't know the extent of changes in the fork) with a different versioning. 😕 
Maybe the fork should be a distinct package with a different name?

BTW there is some activity on the original repo with a [v1.2.11](https://github.com/shevek/libspf2/commit/8131fe140704eaae695e76b5cd09e39bd1dd220b) supposedly fixing the CVEs.
It's not a proper tag though...
