From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase no longer builds on x86_64-darwin with zlib 1.2.12
Date: Thu, 07 Apr 2022 21:35:00 +0000
Message-ID: <167708.c1092220702@nixpkgs.nixlore.dev>
In-Reply-To: <167708@nixpkgs.nixlore.dev>
References: <167708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167708#issuecomment-1092220702
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s fair of course - the status quo has lots of underlying factors! I know it’s outside the scope of this issue, but should we all think about how to use some of the recently added Mac build machines to, say, be able to trigger something like a more full nixpkgs-review on packages that could cascade a bunch of failures like this? Barring that, I know that the Darwin maintainers group has grown a lot. If we could find a way to get looped in on some of these changes before merge, that might help avoid the breakage churn. There’s gotta be a way to help Linux-only maintainers and committers prevent regressions more proactively, rather than frantically fixing things after the fact. Sorry I don’t have an obvious solution!
