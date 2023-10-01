From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 18:49:30 +0000
Message-ID: <257452.c1742166501@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742166501
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so I think the cffi-libffi error was probably macOS specific (the https://github.com/NixOS/nixpkgs/pull/258203#issuecomment-1742066971 couldn't reproduce it either). Perhaps the packages didn't build on macOS even before the DuckDB update.

@ak-coram That was my assumption too tbh.

> so either something's broken with my system, or maybe the PR needs a pull --rebase onto master to pick up an unrelated fix?

@danderson That is odd! Happy to rebase (I did so earlier today), but I don't see the same issue.
