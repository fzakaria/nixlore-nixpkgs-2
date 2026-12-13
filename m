From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bazarr: 1.6.2 -> 1.6.3
Date: Sun, 13 Dec 2026 14:21:10 +0000
Message-ID: <601872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601872
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213142110.nfz4_K49ztWAAv3ATTxlUwAp1m1L7c5rDiJ4MGJs4bg@z>

Update Bazarr to [1.6.3](https://github.com/morpheus65535/bazarr/releases/tag/v1.6.3), remove security patches included upstream, and add staticdev as a maintainer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested:
  - [x] Package build, including unit and integration tests.
  - [ ] NixOS VM test (using a package build with package checks disabled; the full package checks passed separately).
  - [ ] Ran nixpkgs-review.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition or significant update.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601872
base-commit: 950988f26131ee2894a71e559033371cf21b51cf
