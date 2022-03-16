From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 3.3.1 -> 3.4.0
Date: Wed, 16 Mar 2022 00:12:40 +0000
Message-ID: <163968.c1068590111@nixpkgs.nixlore.dev>
In-Reply-To: <163968@nixpkgs.nixlore.dev>
References: <163968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163968#issuecomment-1068590111
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would you please disable the tests that they think are most likely to be flaky (i.e. all the pexpect tests and the `history_*` tests) and leave a link back to that issue? pray
> 
> I'm not sure, but seems like it's just `tests/pexpects/exit_handlers.py` on aarch64-linux that's on problematic. We can disable more if needed.

You're right, a smaller scope is better. Thanks!
