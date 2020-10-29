From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetAsyncWebSocket: init at 0.13
Date: Thu, 29 Oct 2020 17:29:06 +0000
Message-ID: <102071.c718906248@nixpkgs.nixlore.dev>
In-Reply-To: <102071@nixpkgs.nixlore.dev>
References: <102071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102071#issuecomment-718906248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102071` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- perl530Packages.NetAsyncWebSocket
- perl532Packages.NetAsyncWebSocket

Tests fail on darwin with sandbox:
```
running tests
t/00use.t ..... ok
t/01client.t .. ok
t/02server.t .. Cannot allocate listening socket - IO::Socket::INET: Operation not permitted at t/02server.t line 20.
t/02server.t .. Dubious, test returned 1 (wstat 256, 0x100)
No subtests run
t/03cross.t ... Cannot allocate listening socket - IO::Socket::INET: Operation not permitted at t/03cross.t line 18.
t/03cross.t ... Dubious, test returned 1 (wstat 256, 0x100)
No subtests run
t/99pod.t ..... skipped: Test::Pod 1.00 required for testing POD

Test Summary Report
-------------------
t/02server.t (Wstat: 256 Tests: 0 Failed: 0)
  Non-zero exit status: 1
  Parse errors: No plan found in TAP output
t/03cross.t (Wstat: 256 Tests: 0 Failed: 0)
  Non-zero exit status: 1
  Parse errors: No plan found in TAP output
Files=5, Tests=18,  2 wallclock secs ( 0.04 usr  0.03 sys +  0.86 cusr  0.54 csys =  1.47 CPU)
Result: FAIL
Failed 2/5 test programs. 0/18 subtests failed.
```
