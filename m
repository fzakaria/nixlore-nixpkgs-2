From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flare-floss: init at 1.7.0
Date: Tue, 20 Apr 2021 23:25:11 +0000
Message-ID: <120001.c823664094@nixpkgs.nixlore.dev>
In-Reply-To: <120001@nixpkgs.nixlore.dev>
References: <120001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120001#issuecomment-823664094
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120001` at 462dc266 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.cxxfilt
- python39Packages.cxxfilt

  3 packages built successfully:

- flare-floss
- python38Packages.plugnplay
- python39Packages.plugnplay

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/plugnplay/default.nix:15:0:
```
   |
15 |     description = "A Generic plug-in system for python applications";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/security/flare-floss/default.nix:27:0:
```
   |
27 |     description = "Automatically extract obfuscated strings from malware";
   | ^
```
--------

Result of `nixpkgs-review pr 120001` at 462dc266 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.cxxfilt
- python39Packages.cxxfilt

  3 packages built successfully:

- flare-floss
- python38Packages.plugnplay
- python39Packages.plugnplay

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/security/flare-floss/default.nix:27:0:
```
   |
27 |     description = "Automatically extract obfuscated strings from malware";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/plugnplay/default.nix:15:0:
```
   |
15 |     description = "A Generic plug-in system for python applications";
   | ^
```
