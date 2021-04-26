From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 11 with libc++ does not work
Date: Mon, 26 Apr 2021 15:29:57 +0000
Message-ID: <120727.c826932257@nixpkgs.nixlore.dev>
In-Reply-To: <120727@nixpkgs.nixlore.dev>
References: <120727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120727#issuecomment-826932257
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be missing something, but the mentioned revision (abb55ca1315) has LLVM 11.1 not 11.0-rc5; and testing the libcxxStdenv for LLVM 11 on that revision seems to work here.  (and unfortunately means I can't reproduce your failure :().

So seems to be fixed on the channel you already have, as well as on latest master, FWIW.
Not saying there isn't a bug (seems worth sorting out where you're getting -rc5 from, not sure how to best go about doing so), but unsure where it might be :).

Hope this helps!
