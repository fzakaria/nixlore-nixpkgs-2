From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with gcc 11
Date: Sat, 21 Jan 2023 11:12:16 +0000
Message-ID: <211776.c1399230694@nixpkgs.nixlore.dev>
In-Reply-To: <211776@nixpkgs.nixlore.dev>
References: <211776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211776#issuecomment-1399230694
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I confirmed with `NIX_DEBUG` that the flag is being set, so it must be something else.

You need to set the flag in all of `nheko`'s dependencies too.  If you're trying to fix it that way.
