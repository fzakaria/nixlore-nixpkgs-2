From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package haskellPackages.liquid-fixpoint is marked as broken
Date: Tue, 07 Feb 2023 17:44:39 +0000
Message-ID: <215073.c1421190342@nixpkgs.nixlore.dev>
In-Reply-To: <215073@nixpkgs.nixlore.dev>
References: <215073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215073#issuecomment-1421190342
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was automatically marked as broken in ef43bede6dbf. The build failure seems to be caused by the following error in the test suite:
```
running tests
Running 2 test suites...
Test suite test-rest: RUNNING...
test-rest: z3: createProcess: posix_spawnp: does not exist (No such file or directory)
Test suite test-rest: FAIL
Test suite logged to: dist/test/rest-rewrite-0.4.1-test-rest.log
Test suite rest: RUNNING...
rest: z3: createProcess: posix_spawnp: does not exist (No such file or directory)
Test suite rest: FAIL
Test suite logged to: dist/test/rest-rewrite-0.4.1-rest.log
0 of 2 test suites (0 of 2 test cases) passed.
```
