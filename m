From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Sat, 18 Nov 2023 20:35:04 +0000
Message-ID: <228387.c1817628721@nixpkgs.nixlore.dev>
In-Reply-To: <228387@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#issuecomment-1817628721
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not being explicit about this:

I don't really want to support this (if you want sudo semantics, use sudo, IMHO; you can enable both at the same time just fine).

That said, I won't prevent it from being merged if somebody else comes along and approves it. ~~However, if that does happen, I'd strongly request that you (or someone else who wants to maintain this part of the module) add themselves to the `meta.maintainers` list at the bottom.~~ (I missed that already happened)
