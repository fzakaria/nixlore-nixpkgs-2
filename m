From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: 8.0 -> 9.1
Date: Mon, 03 May 2021 10:13:37 +0000
Message-ID: <120549.c831163693@nixpkgs.nixlore.dev>
In-Reply-To: <120549@nixpkgs.nixlore.dev>
References: <120549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120549#issuecomment-831163693
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually everything except `libterminfo`, `libcurses`, `man`, `uudecode` and `libedit` builds on darwin.

Did libterminfo build before this change?  Everything else is expected,
I think.  (Well, uudecode is new, but I never tested it on Darwin.)
