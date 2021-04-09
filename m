From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: reenable tests, add necessary deps
Date: Fri, 09 Apr 2021 06:46:10 +0000
Message-ID: <118879.c816453043@nixpkgs.nixlore.dev>
In-Reply-To: <118879@nixpkgs.nixlore.dev>
References: <118879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118879#issuecomment-816453043
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118879` at bcf30d42 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- mailman
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.mailman
- python39Packages.mailman-hyperkitty

  7 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:27:5:
```
   |
27 |     (fetchpatch {
   |     ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/servers/mail/mailman/default.nix:32:13:
```
   |
32 |       url = https://gitlab.com/mailman/mailman/-/commit/9613154f3c04fa2383fbf017031ef263c291418d.patch;
   |             ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/servers/mail/mailman/default.nix:56:0:
```
   |
56 |     description = "Free software for managing electronic mail discussion and newsletter lists";
   | ^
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
Near pkgs/servers/mail/mailman/default.nix:31:5:
```
   |
31 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:35:5:
```
   |
35 |     ./log-stderr.patch
   |     ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/servers/mail/mailman/default.nix:28:13:
```
   |
28 |       url = https://gitlab.com/mailman/mailman/-/commit/4b206e2a5267a0e17f345fd7b2d957122ba57566.patch;
   |             ^
```
--------

Result of `nixpkgs-review pr 118879` at bcf30d42 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- mailman
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python39Packages.mailman
- python39Packages.mailman-hyperkitty

  7 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:35:5:
```
   |
35 |     ./log-stderr.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:31:5:
```
   |
31 |     (fetchpatch {
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/servers/mail/mailman/default.nix:56:0:
```
   |
56 |     description = "Free software for managing electronic mail discussion and newsletter lists";
   | ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/servers/mail/mailman/default.nix:28:13:
```
   |
28 |       url = https://gitlab.com/mailman/mailman/-/commit/4b206e2a5267a0e17f345fd7b2d957122ba57566.patch;
   |             ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/servers/mail/mailman/default.nix:32:13:
```
   |
32 |       url = https://gitlab.com/mailman/mailman/-/commit/9613154f3c04fa2383fbf017031ef263c291418d.patch;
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
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/mail/mailman/default.nix:27:5:
```
   |
27 |     (fetchpatch {
   |     ^
```
