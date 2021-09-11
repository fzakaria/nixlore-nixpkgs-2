From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Sat, 11 Sep 2021 14:30:27 +0000
Message-ID: <137247.c917416952@nixpkgs.nixlore.dev>
In-Reply-To: <137247@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#issuecomment-917416952
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this not supposed to work on darwin at all ?
> I'm just wondering if there is a way to make it work.
> I couldn't find any reference to osx on the repo in the docs, but there seemed to be a commit message that mentioned it.

@happysalada, looks like there is some [Makefile rules for the darwin platform](https://0xacab.org/search?search=darwin&group_id=52&project_id=1042&scope=&search_code=true&snippets=false&repository_ref=&nav_source=navbar) but I do not have such platform to test them. If you're able to build on `darwin` I guess submitting your fix would work by opening a PR against https://github.com/ju1m/nixpkgs/tree/bitmask
