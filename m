From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_accountsservice:_22.08.8_=E2=86=92_23.13.9?=
Date: Sun, 28 May 2023 09:57:52 +0000
Message-ID: <234592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234592
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I never touch this package before, hopefully I am not breaking stuff.

https://gitlab.freedesktop.org/accountsservice/accountsservice/-/compare/22.08.8...23.13.9

Or the patched accountsservice: https://github.com/bobby285271/accountsservice/compare/22.08.8-patched..23.13.9-patched-unreviewed

#### Commits prefixed with `tests`

I don't think we run tests right now.

- [ ] [`tests: fix the signature for the SetLocked call`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/fea3ecdc8e4877eb1960f5ec3ae319a3fd1aea26)
- [ ] [`tests: fix invocation of AddUser`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/c588aea01bcc20353f8d28a78125e211bdc25097)
- [ ] [`tests: Pass a correctly-formatted locale in tests`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/d1f28a70ed46499fa7e33918b25a5e7695b7aa9b)
- [ ] [`tests: Add tests for new locale verification`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/6ac57af143aa023231e4851af5cc16f83f96644d) `meson.build`
- [ ] [`tests: Add sufficient data to allow the daemon to run`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/1777c0393914880800a01ce146a56f975ca06f25)
- [ ] [`tests: Add simple daemon test`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/b7aade9391ab49ff551fd60e6f5c7e63f93ffd1b) `meson.build`
- [ ] [`tests: Add test for getting user data`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/93d3aaa2741aa74df5c6de3e23b60def1168b292)
- [ ] [`tests: Add test for another invalid locale`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/068038f7876af3106851a1eb2b696ec89824e9a0)
- [ ] [`tests: Add polkit support`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/69a6101faa46b5f6825f346271b1776e2ca912f0)
- [ ] [`tests: Add test for setting invalid language`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/9f102a9c28537e87ad997010ad7c00f7935c9bad)
- [ ] [`tests: Set locale from simple daemon test`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/7ba53f819e01e018eefdedef1a5ba4cc9d263e21)
- [ ] [`tests: Add library tests for "Languages" property`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/6bbe1d22377ce0ccdaf5574cec98f178b67111c4)
- [ ] [`tests: Add daemon tests for new Languages property`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/283a736b1fc3210820074d48eeb3e113d1e99f3d)
- [ ] [`tests: Add test for GetUsersLanguages() method`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/defe78a4f77608053fe9e3bfaf26c2ad751e01ee)
- [ ] [`tests: Support multiple users for user data`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/ed0021b9939ed702f6449948615e14c18cb5f93f)
- [ ] [`tests: Add second user to test data`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/eeaa2d041ae64c51164e03a9335d8dcc28bf7c50)
- [ ] [`tests: Fix tests for 2nd user`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/d1bdde95aab7bab193f06a0a1b9d0ac418772566)
- [ ] [`tests: Fix dbusmock accountservice template user parameterization`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/c7554931bbb673316a2c5541e0de4ddf25495a2f)
- [ ] [`tests: Add test for multiple in-flight get_user calls`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/24645afea0da48496914614b4c0f0ab1d3d743d5)

#### Commits prefixed with `ci`

Some of them also touches tests.

- [ ] [`ci: Hide CI_JOB_JWT`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/24a22484111a156e3796175c54596bc19df776fe)
- [ ] [`ci: Expose logs for the build too`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/477a05f2d1838a94d918afb123bfd44bbd23dc37)
- [ ] [`ci: Install git so the version script actually works`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/41747b8d6c6512b8564f5fd3c9ccc65e7fc2e2c0)
- [ ] [`ci: Run tests as a normal user`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/30316f99ee5c4c90e23c597a5482beea8519dd9e)
- [ ] [`ci: Fail tests when some are skipped`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/cecc08d8afde162558000cc62055c88a35605947)
- [ ] [`ci: Run test suite under valgrind`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/ce75232458fb901286ae24d94f917ad8686b5b9a)
- [ ] [`ci: Make sure all locales are installed`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/90d9601b29e8b013a0821b63333fb9e677feec43)
- [ ] [`ci: Fail run-tests if something fails`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/f4bf6ffe4d31cf3eedfa03f9c0b798ed8d42fb87)
- [ ] [`ci: Only run ci stuff on merge requests`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/ca5cbab77b934ea899fbd230f7444231efe101d6)
- [ ] [`ci: Do a coding style check`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/d25f48f44487d1ef14e46629d66faf8790698b65) `meson.build`
- [ ] [`CI: Install systemd, for /usr/share/pkgconfig/systemd.pc`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/d3124929e027f00576f38b6f6213508e53739753)
- [ ] [`CI: Fix build in a fork whose name is not accountsservice`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/47242308957afa7fb1f631e13a9049e9864862a7)
- [ ] [`CI: Pass --gcov-ignore-parse-errors to gcovr`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/a929c4c12375817954bfaedb8ea13568fcbb8b11)

#### Translations

- [ ] [`Update hr.po`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/4e14a89d8a1bcf1fc6433b41e068e18e57c5a7bc)
- [ ] [`Update Catalan translation`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/a763870139c1cc04f0f8042ce0859a33ef4d1212)
- [ ] [`Update Hungarian translation`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/ca97a41fd56ba57f4f4479d31b80ed82b92406cd)
- [ ] [`Update Hindi (hi) translation`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/a53bc047d9d641e8a414c976116cc40757da4455)
- [ ] [`po: Update Georgian translation`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/1f1e67cafdde263b81033b535338bd85bd534808)
- [ ] [`Update friulian translation`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/52df9d773bb285d2c66891722d31748da9ebf1f0)
- [ ] [`Update POTFILES.in`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/c15cef7274866d2a750e9207305ea1ae1bf11365)

#### Non-trivial commits

- [x] [`daemon: Reload users less aggressively on wtmp changes`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/836a9135fe2d8fdc7d6de3a6d11fb9a5fd05f926)
- [x] [`util: Drop spawn_with_login_uid function`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/aef0cf1379a07e7d9819b15ff1045a181043ac8b)
- [x] [`user: Fix API docs to use neutral gender`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/4505bd3d1d2338c90f28db067b72c7a6c8f8fdb2)
- [x] [`data: Fix possessives`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/05b09e6e14025ad8d5f9ef4c1c7831c683d4c51c)
- [x] [`util: Add XPG locale verification function`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/e4488b3ead25ea413a915085e911df5918233daa)
- [x] [`util: Add locale verification function`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/dd34d89b668254aa8b05192d396ab9f3069a0c28)
- [x] [`user: Return an error when setting invalid language`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/bed11bbec1a4cf17ef504c71ce4c48036eb17786)
- [x] [`user: Throw a warning for invalid locales`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/9c3345bd425b1c1ff01bfcca378633d125593d29)
- [x] [`build: Fix warning about run_command() usage`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/48ba464c68e111fb701d9ddc5c8859cfdef5999f) `meson.build`
- [x] [`all: Use pragma once`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/67d05e1ba9018eb0927634a38909fc19eeec28ca)
- [x] [`user-classify: Remove unused password hash argument`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/c8c648a8fe9917c83241ffc217218564b6a85a59)
- [x] [`README: Remove outdated INSTALL file`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/6d2bad606f53b3878cbdfc20b0eeb69e75d947cc)
- [x] [`build: Fix cwd != srcdir in generate-version.sh`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/f4634024097680ebb7dd3555e84f44c2bba09f84)
- [x] [`build: Add mocklibc subproject`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/3f96fa3133396d2c821cf665e8ca7a58669d1bfb) `meson.build`
- [x] [`user: Add helper to allow overriding the root directory`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/952105f3d9580ba1e7a28907769a9cf575ce0c48) `meson.build`
- [x] [`main: Use new overridable USERDIR`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/6618e08bd6468c5197f5336fdfea7b87c6c570b4)
- [x] [`main: Use new overridable ICONDIR`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/1adecd296f8ef0f2e79c7ed3c4c76b18677828ae)
- [x] [`main: Use new overridable sysconfdir`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/a1a4ca85f8b3318b276de1387c077b2131dbe8cf)
- [x] [`user: Add "Languages" user property`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/881e0ea74414d0b5442400e339bd23abf3313e4e)
  - Currently handle `user_set_languages` the same way as `user_set_language`
- [x] [`daemon: Move uid variable where it's used`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/07dadfd22e2e3fa6419eb3e931f08aff5c5467e6)
- [x] [`daemon: Add GetUsersLanguages() function`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/f49f6c46bbfcc3376cb498c9ab9bc91a1efde93a)
- [x] [`src: Run entire tree through uncrustify`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/35a4410faf8a13755208ac8a6c1cdfcedac54875)
  - Treewide format
- [x] [`user: Replace usermod -p with chpasswd -e`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/4fde420a7b25d1a54bdb4e4ade67770a5ac79d02)
  - Oh hardcoded absolute path
  - CVE-2012-6655
- [x] [`daemon: Clarify use of generator_state->users`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/eba98a3b83dc2b00a31cf6f4eaee593ee4d216e1)
- [x] [`daemon: Define local users as being exactly those present in /etc/shadow`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/c7c8945460324d0dc879fc452d8ee12dfc61d184)
- [x] [`user: Use correct format strings to print accounts_user_get_uid()`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/a1a330b8720e4bc1c2154f120196372627dc7b2a)
- [x] [`Annotate varargs functions with G_GNUC_PRINTF`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/c142812f7653cd1f6e52224da8410cd09f102a4f)
- [x] [`daemon: Don't crash if /etc/shadow doesn't exist`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/322165ea2e1c1c4715d532910ccb31b3d1e0a04e)
- [ ] [`Add lightdm autologin support`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/68e8a5d3d57344e893becdd80a4ead48438717e8) `meson.build`
  - Not sure if anything needs to be done here
- [x] [`meson.build: fix -Wimplicit-function-declaration in configure tests for printf`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/453f893e3c38c209ae9dff47bca74ccb33a5bd34) `meson.build`
- [x] [`daemon: Track local users outside of fgetpwent generator`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/78794fafaf1d3228a4b0b70c9eea53dba37c9497)
- [x] [`user: Support new LocalAccount property in cache file`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/15e6a4c3a2982bdc6619258af34f13ba0f71046f) `23.11.69`
- [x] [`subprojects: Add mocklibc to package cache`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/a5bec981764fa9b298bc4f7fdb8797404763b090)
- [x] [`daemon: Fix boot delay`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/b9baa7113b7fc651feca317d691297abd9312e76)
- [x] [`user-manager: Don't prematurely free duplicate ActUser objects`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/485b10740e46702952aeacafe0cf94bf8cc21f2e)
- [x] [`user-manager: Add cancellable to fetch user requests`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/3ca35f267628cc80fa1299265e30bc6c9c742199)
- [x] [`user-manager: Cope with buggy callers better`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/a6e627bf5797a812aebe90ad840b20a4950f064f)
- [x] [`user-manager: Deduplicate ActUser objects when possible`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/ff58f16bd5c75bea47939fed41716845cd427208)
- [x] [`user-manager: Track non-existent users`](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/commit/57e491f5e6f3da2d5a949f4f8747c8f4e8ed799d) `23.13.9`

----

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234592
base-commit: 4e1b566701f9f56a9b15baa5fe3159051538826b
