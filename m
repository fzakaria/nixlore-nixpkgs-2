From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 3.3.1 -> 3.4.0
Date: Tue, 15 Mar 2022 14:03:15 +0000
Message-ID: <163968.c1068025308@nixpkgs.nixlore.dev>
In-Reply-To: <163968@nixpkgs.nixlore.dev>
References: <163968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163968#issuecomment-1068025308
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From that issue, it seems that the pexpect tests are just flaky (and indeed, I was able to get a few successful builds on the community box every once in a while).

Exactly what I thought, the test error doesn't look that serious and I assume it's not due to fish itself.

> Would you please disable the tests that they think are most likely to be flaky (i.e. all the pexpect tests and the `history_*` tests) and leave a link back to that issue? 🙏

I'm not sure, but seems like it's just `tests/pexpects/exit_handlers.py` on aarch64-linux that's on problematic. We can disable more if needed.
