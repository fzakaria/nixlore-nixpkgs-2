From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tests.texlive: several new tests
Date: Sat, 26 Aug 2023 12:42:03 +0000
Message-ID: <248960.c1694332885@nixpkgs.nixlore.dev>
In-Reply-To: <248960@nixpkgs.nixlore.dev>
References: <248960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248960#issuecomment-1694332885
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a warning, while renaming `tex` to `text`, I have changed the scheme of the opentype tests to `scheme-small`. Always check:

@GrahamcOfBorg build tests.texlive

@veprbl these new tests are quite handy, best if you merge the test-related patches (this one, and the fixed hashes test) before the other big things.
