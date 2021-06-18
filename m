From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.numpy: enable tests on pypy
Date: Fri, 18 Jun 2021 22:17:29 +0000
Message-ID: <127071.c864299709@nixpkgs.nixlore.dev>
In-Reply-To: <127071@nixpkgs.nixlore.dev>
References: <127071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127071#issuecomment-864299709
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:/

Is it normal for many tests to fail but for the `checkPhase` to "pass" these days?

```
= 93 failed, 12443 passed, 878 skipped, 1208 deselected, 22 xfailed in 499.83s (0:08:19) =
```

This is for `python39Packages.numpy` on macos 10.15, cherry-picked across to master for testing.
