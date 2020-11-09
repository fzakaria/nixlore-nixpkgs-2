From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogdns: install shell completions and man page
Date: Mon, 09 Nov 2020 10:36:31 +0000
Message-ID: <103192.c723926579@nixpkgs.nixlore.dev>
In-Reply-To: <103192@nixpkgs.nixlore.dev>
References: <103192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103192#issuecomment-723926579
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you checked the closure size ? bringing pandoc in is huge. As much as I love having manpages, maybe it should be gated behing a withManpage flag.

Good point. I think not having a man page is a suboptimal experience, so I opened an upstream issue to ask if they could include the generated man page in the repository:

https://github.com/ogham/dog/issues/3
