From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine: gecko 2.47.1 -> 2.47.2 and add tests
Date: Mon, 31 May 2021 19:51:54 +0000
Message-ID: <125118.c851653293@nixpkgs.nixlore.dev>
In-Reply-To: <125118@nixpkgs.nixlore.dev>
References: <125118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125118#issuecomment-851653293
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello.exe is [GNU Hello](https://www.gnu.org/software/hello/).  It prints "Hello, world!".  It doesn't require gecko, but wine notices that gecko is missing while it is initialising ~/.wine/ and mentions this.  A smarter, better wine might wait until gecko is actually needed before attempting to load it, which would allow this test to pass incorrectly.  So it's not a great test, but it's much better than nothing.
