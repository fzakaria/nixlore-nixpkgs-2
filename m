From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocsparse: init at 2.3.2-5.3.1
Date: Fri, 28 Oct 2022 03:25:54 +0000
Message-ID: <197455.c1294401633@nixpkgs.nixlore.dev>
In-Reply-To: <197455@nixpkgs.nixlore.dev>
References: <197455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197455#issuecomment-1294401633
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before not all tests were passing after I ran it longer because ``${rocsparse.test}`` was missing the generated matrices directory. That is fixed now.

```console
[----------] Global test environment tear-down
[==========] 282847 tests from 328 test suites ran. (9524521 ms total)
[  PASSED  ] 282847 tests.
```
