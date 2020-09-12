From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.1
Date: Sat, 12 Sep 2020 18:24:47 +0000
Message-ID: <97730.c691527160@nixpkgs.nixlore.dev>
In-Reply-To: <97730@nixpkgs.nixlore.dev>
References: <97730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97730#issuecomment-691527160
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests fail for me on linux x86_64:

```
solidity/test/boostTest.cpp(115): error: in "smtCheckerTests/modifiers/modifier_code_after_placeholder": Test expectation mismatch.
Expected result:
  Warning 4984: (203-208): Overflow (resulting value larger than 2**256 - 1) happens here.
  Warning 6328: (136-149): Assertion violation happens here
Obtained result:
  Warning 4984: (203-208): Overflow (resulting value larger than 2**256 - 1) happens here
  Warning 6328: (136-149): Assertion violation happens here
solidity/test/boostTest.cpp(115): error: in "smtCheckerTests/types/tuple_assignment_array_empty": Test expectation mismatch.
Expected result:
  Warning 6328: (136-153): Assertion violation happens here
Obtained result:
  Warning 6328: (136-153): Assertion violation happens here.
solidity/test/boostTest.cpp(115): error: in "smtCheckerTests/functions/functions_external_2": Test expectation mismatch.
Expected result:
  Warning 4661: (297-321): Assertion violation happens here
Obtained result:
  Warning 1218: (297-321): Error trying to invoke SMT solver.
  Warning 4661: (297-321): Assertion violation happens here
```
