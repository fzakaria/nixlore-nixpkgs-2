From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sun, 04 Jun 2023 21:55:02 +0000
Message-ID: <234859.c1575747466@nixpkgs.nixlore.dev>
In-Reply-To: <234859@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#issuecomment-1575747466
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode, not macrocheck, `machocheck`.

Replying here to document since this was discussed on Matrix: Apple doesn’t appear to ship `machocheck`, so it’s not included. It looks like it’s [used][1] by ld64 for some tests.

[1]: https://github.com/search?q=org%3Aapple-oss-distributions+machocheck&type=code
