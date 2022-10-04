From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: Treat --forked problems on darwin
Date: Tue, 04 Oct 2022 02:11:53 +0000
Message-ID: <194308.c1266304335@nixpkgs.nixlore.dev>
In-Reply-To: <194308@nixpkgs.nixlore.dev>
References: <194308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194308#issuecomment-1266304335
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, precisely why I don't want to disable `--forked` in general.

I wonder if we would be better of just disabling fork safety. It's safety after all, not security. And only during tests.
