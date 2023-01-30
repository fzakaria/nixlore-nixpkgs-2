From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unvanquished: 0.53.2 -> 0.54.0
Date: Mon, 30 Jan 2023 12:48:27 +0000
Message-ID: <213574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213574
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Release announcement: https://unvanquished.net/unvanquished-0-54-armed-and-dangerous/
Known issues: https://github.com/Unvanquished/Unvanquished/milestone/27, one important one is that [bot have trouble navigating the alien base on chasm and vega](https://github.com/Unvanquished/Unvanquished/issues/2389).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [ ] <del>Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages</del>
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - [x] client
  - [x] server
  - [ ] <del>tty-client</del> (this is mostly a debug tool)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Things that would be nice to do in subsequent PR would be:
* enabling support for arm (I'd like to do it soonish, in another PR)
* enabling unit tests in cmake (they are basically empty now so it's not a high priority)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213574
base-commit: 1c906ccc36dc88a45437a4249b9157f2ce3b4158
