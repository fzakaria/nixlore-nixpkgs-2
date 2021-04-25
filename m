From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.robotframework: 4.0 -> 4.0.1
Date: Sun, 25 Apr 2021 14:40:57 +0000
Message-ID: <120605.r644147727@nixpkgs.nixlore.dev>
In-Reply-To: <120605@nixpkgs.nixlore.dev>
References: <120605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120605#pullrequestreview-644147727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Ran 0 tests in 0.000s

Please add something like
```nix
checkPhase = ''
  ${python.interpreter} utest/run.py
'';
```

See https://github.com/robotframework/robotframework/tree/master/utest.
