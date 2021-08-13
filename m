From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friture: unstable-2020-02-16 -> 0.47
Date: Fri, 13 Aug 2021 22:53:09 +0000
Message-ID: <133781.c898758103@nixpkgs.nixlore.dev>
In-Reply-To: <133781@nixpkgs.nixlore.dev>
References: <133781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133781#issuecomment-898758103
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133781` at 17f65679 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- friture

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/audio/friture/default.nix:40:0:
```
   |
40 |     description = "A real-time audio analyzer";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/audio/friture/default.nix:32:5:
```
   |
32 |     ./unlock_constraints.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 133781` at 17f65679 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- friture

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/audio/friture/default.nix:32:5:
```
   |
32 |     ./unlock_constraints.patch
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/audio/friture/default.nix:40:0:
```
   |
40 |     description = "A real-time audio analyzer";
   | ^
```
