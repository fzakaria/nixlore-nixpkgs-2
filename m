From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.asdf-standard: 1.0.2 -> 1.0.3
Date: Wed, 10 Aug 2022 08:02:12 +0000
Message-ID: <185787.c1210307729@nixpkgs.nixlore.dev>
In-Reply-To: <185787@nixpkgs.nixlore.dev>
References: <185787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185787#issuecomment-1210307729
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 185787` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.asdf
- python39Packages.asdf

  4 packages built:

- python310Packages.asdf-standard
- python310Packages.asdf-transform-schemas
- python39Packages.asdf-standard
- python39Packages.asdf-transform-schemas

Actual failures are from arrow-cpp:
```
error: builder for '/nix/store/qaf9zs5wnyjsbfyqnbkvmnw9wf4b7k01-arrow-cpp-8.0.0.drv' failed with exit code 8;
       last 10 log lines:
       > filesystem            =   3.46 sec*proc (3 tests)
       > parquet-tests         =  16.48 sec*proc (7 tests)
       > plasma-tests          =   0.72 sec*proc (1 test)
       > unittest              = 263.11 sec*proc (66 tests)
       >
       > Total Test time (real) = 138.65 sec
       >
       > The following tests FAILED:
       >         52 - arrow-flight-test (Failed)
       > Errors while running CTest
       For full logs, run 'nix log /nix/store/qaf9zs5wnyjsbfyqnbkvmnw9wf4b7k01-arrow-cpp-8.0.0.drv'.
```
