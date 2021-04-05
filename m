From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailman: 3.3.1 -> 3.3.4 and python3Packages.aiosmtpd: 1.2.1 -> 1.4.2
Date: Mon, 05 Apr 2021 02:20:09 +0000
Message-ID: <118527.c813146201@nixpkgs.nixlore.dev>
In-Reply-To: <118527@nixpkgs.nixlore.dev>
References: <118527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118527#issuecomment-813146201
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118527` at dc328861 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- mailman
- python38Packages.aiosmtpd
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.aiosmtpd
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- sourcehut.listssrht

  8 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:28:5:
```
   |
28 |     (fetchpatch {
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiosmtpd/default.nix:26:0:
```
   |
26 |     description = "Asyncio based SMTP server";
   | ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/servers/mail/mailman/default.nix:25:13:
```
   |
25 |       url = https://gitlab.com/mailman/mailman/-/commit/4b206e2a5267a0e17f345fd7b2d957122ba57566.patch;
   |             ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/servers/mail/mailman/default.nix:29:13:
```
   |
29 |       url = https://gitlab.com/mailman/mailman/-/commit/9613154f3c04fa2383fbf017031ef263c291418d.patch;
   |             ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:32:5:
```
   |
32 |     ./log-stderr.patch
   |     ^
```
- warning: unused-argument

Unused argument: `lazr_delegates`.
Near pkgs/servers/mail/mailman/default.nix:2:54:
```
  |
2 | , flufl_bounce, flufl_i18n, flufl_lock, lazr_config, lazr_delegates, passlib
  |                                                      ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:24:5:
```
   |
24 |     (fetchpatch {
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mail/mailman/default.nix:55:0:
```
   |
55 |     description = "Free software for managing electronic mail discussion and newsletter lists";
   | ^
```
--------

Result of `nixpkgs-review pr 118527` at 3faeac70 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- mailman
- python38Packages.aiosmtpd
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.aiosmtpd
- python39Packages.mailman
- python39Packages.mailman-hyperkitty
- sourcehut.listssrht

  8 suggestions:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/servers/mail/mailman/default.nix:25:13:
```
   |
25 |       url = https://gitlab.com/mailman/mailman/-/commit/4b206e2a5267a0e17f345fd7b2d957122ba57566.patch;
   |             ^
```
- warning: unused-argument

Unused argument: `lazr_delegates`.
Near pkgs/servers/mail/mailman/default.nix:2:54:
```
  |
2 | , flufl_bounce, flufl_i18n, flufl_lock, lazr_config, lazr_delegates, passlib
  |                                                      ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiosmtpd/default.nix:26:0:
```
   |
26 |     description = "Asyncio based SMTP server";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:32:5:
```
   |
32 |     ./log-stderr.patch
   |     ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/servers/mail/mailman/default.nix:29:13:
```
   |
29 |       url = https://gitlab.com/mailman/mailman/-/commit/9613154f3c04fa2383fbf017031ef263c291418d.patch;
   |             ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mail/mailman/default.nix:55:0:
```
   |
55 |     description = "Free software for managing electronic mail discussion and newsletter lists";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:28:5:
```
   |
28 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:24:5:
```
   |
24 |     (fetchpatch {
   |     ^
```
