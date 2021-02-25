From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest: 6.1.2 -> 6.2.2
Date: Thu, 25 Feb 2021 07:57:42 +0000
Message-ID: <113382.c785698768@nixpkgs.nixlore.dev>
In-Reply-To: <113382@nixpkgs.nixlore.dev>
References: <113382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113382#issuecomment-785698768
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are passing with pytest-6.1.2

```bash
============================= test session starts ==============================
platform linux -- Python 3.8.7, pytest-6.1.2, py-1.9.0, pluggy-0.13.1
rootdir: /build/pytest-subtests-0.4.0
plugins: subtests-0.4.0
collected 21 items                                                             

tests/test_subtests.py .s.s.s..s..s.xx......                             [100%]

=================== 14 passed, 5 skipped, 2 xfailed in 0.87s ===================
```

https://github.com/NixOS/nixpkgs/pull/114324 contains an update to 0.4.0 of `pytest-subtests`. I doubt that it helps as upstream claims that they have fixed the `pytest-6` support in 0.3.2.
