From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.1
Date: Sun, 20 Sep 2020 16:09:26 +0000
Message-ID: <97730.r492204677@nixpkgs.nixlore.dev>
In-Reply-To: <97730@nixpkgs.nixlore.dev>
References: <97730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97730#pullrequestreview-492204677
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still getting failures:
```
builder for '/nix/store/1bwdqa1k0ykk2qc3x4x7wacx7c6c5g3s-solc-0.7.1.drv' failed with exit code 1; last 10 log lines:
  Expected result:
    Warning 4661: (297-321): Assertion violation happens here
  Obtained result:
    Warning 1218: (297-321): Error trying to invoke SMT solver.
    Warning 4661: (297-321): Assertion violation happens here

  ***

  *** 3 failures are detected in the test module "SolidityTests"
```
