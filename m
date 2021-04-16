From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 4.10.0 -> 4.10.1
Date: Fri, 16 Apr 2021 10:44:14 +0000
Message-ID: <119602.c821088448@nixpkgs.nixlore.dev>
In-Reply-To: <119602@nixpkgs.nixlore.dev>
References: <119602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119602#issuecomment-821088448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why one of the tests fails for me:

```
--- PASS: TestIgnoreDir (0.00s)
=== RUN   TestFlags
    dir_test.go:76:
                Error Trace:    dir_test.go:76
                Error:          Not equal:
                                expected: 0
                                actual  : 512
                Test:           TestFlags
--- FAIL: TestFlags (0.00s)
=== RUN   TestHardlink
--- PASS: TestHardlink (0.00s)
```
