From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Reduce the closure size of various qt6 packages
Date: Sat, 31 Dec 2022 10:12:50 +0000
Message-ID: <208440.c1368195255@nixpkgs.nixlore.dev>
In-Reply-To: <208440@nixpkgs.nixlore.dev>
References: <208440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208440#issuecomment-1368195255
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In some cases I addressed the `__FILE__` issues (via `assert` or similar) by injecting `#line` directives

~~This approach is less applicable on qt, which has a bunch of macros like `QTEST_ASSERT`, and their definitions are scattered everywhere.~~

Ah I misunderstood the solution, this looks nice to have a try!
