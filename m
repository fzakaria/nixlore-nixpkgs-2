From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obitools3: fix build on aarch64 + formatting
Date: Mon, 13 Sep 2021 12:18:54 +0000
Message-ID: <137636.c918134742@nixpkgs.nixlore.dev>
In-Reply-To: <137636@nixpkgs.nixlore.dev>
References: <137636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137636#issuecomment-918134742
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137636` at 11ec1962 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- obitools3

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/science/biology/obitools/obitools3.nix:32:0:
```
   |
32 |     description = "Management of analyses and data in DNA metabarcoding";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/science/biology/obitools/obitools3.nix:16:45:
```
   |
16 |   patches = lib.optional stdenv.isAarch64 [ ./no-sse-on-arch64.patch ];
   |                                             ^
```
