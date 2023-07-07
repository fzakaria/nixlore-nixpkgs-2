From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cryptography: 40.0.1 -> 41.0.1
Date: Fri, 07 Jul 2023 17:05:24 +0000
Message-ID: <238965.c1625698852@nixpkgs.nixlore.dev>
In-Reply-To: <238965@nixpkgs.nixlore.dev>
References: <238965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238965#issuecomment-1625698852
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I encountered one new test failure in Twisted ([twisted/twisted#11892](https://github.com/twisted/twisted/issues/11892)) which I ended up patching in a skip for (it looks like a test bug to me, but it's also not entirely trivial to make sense of)

Upstream confirms this is a bug in Twisted's test suite which has already been fixed (but not released) - https://github.com/twisted/twisted/pull/11878
