From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] `types.path`: Do not allow lists of strings
Date: Sat, 31 Dec 2022 00:11:24 +0000
Message-ID: <208168.c1368130624@nixpkgs.nixlore.dev>
In-Reply-To: <208168@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168#issuecomment-1368130624
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I would prefer something like `isStringLike`

> > "Stringlike" is not an existing concept in Nix or Nixpkgs.

> I think we could probably be bold and coin "string-like" for the simple coercion behaviour.

You've convinced me. `isStringLike` it is.

I've changed the names and I've added two more commits at the end hoping for a performance improvement. I'm waiting for the ofborg eval performance report for that.
