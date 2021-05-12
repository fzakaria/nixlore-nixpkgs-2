From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telfhash: add support for new TLSH hash format, which has been the default since TLSH 4.0.0. Deprecate support for the old format.
Date: Wed, 12 May 2021 19:12:22 +0000
Message-ID: <122746.c840031940@nixpkgs.nixlore.dev>
In-Reply-To: <122746@nixpkgs.nixlore.dev>
References: <122746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122746#issuecomment-840031940
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122746` at f11beaae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.telfhash
- python39Packages.telfhash

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.056s’
Near pkgs/development/python-modules/telfhash/default.nix:46:0:
```
   |
46 |     description = "Symbol hash for ELF files";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/telfhash/default.nix:20:15:
```
   |
20 |   patches = [ ./telfhash-new-tlsh-hash.patch ];
   |               ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.085s’
Near pkgs/development/python-modules/telfhash/default.nix:46:0:
```
   |
46 |     description = "Symbol hash for ELF files";
   | ^
```
