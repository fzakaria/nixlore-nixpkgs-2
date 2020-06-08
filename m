From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: 1.14.3 -> 1.14.4
Date: Mon, 08 Jun 2020 10:49:03 +0000
Message-ID: <89334.c640527428@nixpkgs.nixlore.dev>
In-Reply-To: <89334@nixpkgs.nixlore.dev>
References: <89334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89334#issuecomment-640527428
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does cherry-picking [golang/go@ea1437a](https://github.com/golang/go/commit/ea1437a8cdf6bb3c2d2447833a5d06dbd75f7ae4) fix the error?

> https://github.com/golang/go/commit/ea1437a8cdf6bb3c2d2447833a5d06dbd75f7ae4
> On my laptop, before this commit, TestDontCacheBrokenHTTP2Conn
failed 66 times out of 20,000. With this commit, I see 0 out of 20,000.

I've added the patch but it might be had to tell if it fixes it or not. 

The patch doesn't apply for `1.13`. As nothing depends on it, it will be EOL soon and we've already deleted it once I'm not going to bother trying to patch it.
