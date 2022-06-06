From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lispPackages: update to Quicklisp 2022-02-20
Date: Mon, 06 Jun 2022 19:03:59 +0000
Message-ID: <176413.c1147790380@nixpkgs.nixlore.dev>
In-Reply-To: <176413@nixpkgs.nixlore.dev>
References: <176413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176413#issuecomment-1147790380
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Yes, there seem to be circular dependencies. One simple one is between `NAMED-READTABLES` (due to its test suite package) and `TRY` (the test framework it uses, which depends on named-readtables.)

Hmmm.
