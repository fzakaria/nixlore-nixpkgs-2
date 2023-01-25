From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: 2.4 -> 3.0
Date: Wed, 25 Jan 2023 22:28:03 +0000
Message-ID: <212675.c1404310165@nixpkgs.nixlore.dev>
In-Reply-To: <212675@nixpkgs.nixlore.dev>
References: <212675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212675#issuecomment-1404310165
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 test failures:

```
...
FAIL: poke.pkl/in-1.pk execution test
FAIL: poke.pkl/in-2.pk execution test
FAIL: poke.pkl/in-3.pk execution test
Running /build/poke-3.0/testsuite/poke.pktest/pktest.exp ...
Running /build/poke-3.0/testsuite/poke.repl/repl.exp ...
Running /build/poke-3.0/testsuite/poke.std/std.exp ...
Running /build/poke-3.0/testsuite/poke.time/time.exp ...

                === poke Summary ===

# of expected passes            7419
# of unexpected failures        3
# of unsupported tests          3
```

Need more time to triage.

Filed https://sourceware.org/PR30052 upstream.
Ended up being `dejagnu` deficiency in `nixpkgs`: https://github.com/NixOS/nixpkgs/pull/212688
