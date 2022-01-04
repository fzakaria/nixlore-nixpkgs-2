From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice-fresh 7.2.4.1 fails to build on nixos-unstable
Date: Tue, 04 Jan 2022 05:23:59 +0000
Message-ID: <153436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153436
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A test seems to fail because it's year 2022.

https://hydra.nixos.org/job/nixpkgs/trunk/libreoffice-fresh-unwrapped.x86_64-linux

```
[_RUN_____] ScFiltersTest2::testTdf126116
/build/libreoffice-7.2.4.1/sc/qa/unit/subsequent_filters-test2.cxx:1371:ScFiltersTest2::testTdf126116
equality assertion failed
- Expected: 03/03/21
- Actual  : 03/03/22
```

### Additional context

- [127361: CppunitTest_sc_subsequent_filters_test2: fix test depending on current year](https://gerrit.libreoffice.org/c/core/+/127361)
- [127879: Disable broken part of ScFiltersTest2::testTdf126116](https://gerrit.libreoffice.org/c/core/+/127879)
- [127887: CppunitTest_sc_subsequent_filters_test2: check format instead of string](https://gerrit.libreoffice.org/c/core/+/127887)

### Notify maintainers

@7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153436
