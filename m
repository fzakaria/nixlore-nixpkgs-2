From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update SILE to 0.11.0, bump Lua Penlight and Cassowary
Date: Tue, 07 Sep 2021 09:02:56 +0000
Message-ID: <136453.c914126911@nixpkgs.nixlore.dev>
In-Reply-To: <136453@nixpkgs.nixlore.dev>
References: <136453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136453#issuecomment-914126911
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing I see in the push you did is the effects of [cd864ff](https://github.com/NixOS/nixpkgs/commit/cd864fff052fbc001f3b61f0ef4261c22ef8ff24) got lost. Not a huge deal but maybe something that should be fixed at some point (whether this PR or another).

Good thing you noticed that, I confused that with the double `busted` of `cassowary`.

I also noticed that `autoconf` and `automake` are not needed anymore. We [talked about it a little bit in the past](https://github.com/NixOS/nixpkgs/pull/92152#issuecomment-660182374) and now sile acts like all other packages.. I pushed this change as well.
