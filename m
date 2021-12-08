From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Wed, 08 Dec 2021 00:38:43 +0000
Message-ID: <104457.c988380845@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-988380845
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To provide another data-point, on my machine I have 3 tests failing, but not `lei_to_mail.t`... (ran twice, same 3 tests failed)

```
t/extsearch.t              (Wstat: 2048 Tests: 145 Failed: 8)
  Failed tests:  68-69, 75-76, 86, 98, 102, 139
  Non-zero exit status: 8
t/imapd.t                  (Wstat: 256 Tests: 186 Failed: 1)
  Failed test:  183
  Non-zero exit status: 1
t/nntpd.t                  (Wstat: 256 Tests: 110 Failed: 1)
  Failed test:  104
  Non-zero exit status: 1
Files=149, Tests=4730, 107 wallclock secs ( 1.14 usr  0.21 sys + 50.13 cusr 54.98 csys = 106.46 CPU)
Result: FAIL
Failed 3/149 test programs. 10/4730 subtests failed.
```

I'll have a closer look after work if required
