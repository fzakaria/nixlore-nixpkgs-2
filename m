From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xterm:_366_=E2=86=92_367?=
Date: Mon, 29 Mar 2021 14:44:27 +0000
Message-ID: <117943.c809438557@nixpkgs.nixlore.dev>
In-Reply-To: <117943@nixpkgs.nixlore.dev>
References: <117943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117943#issuecomment-809438557
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117943` at 9f227c8e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- crowbar
- herbstluftwm
- notion
- tigervnc
- xterm

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/terminal-emulators/xterm/default.nix:17:3:
```
   |
17 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/terminal-emulators/xterm/default.nix:17:3:
```
   |
17 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/terminal-emulators/xterm/default.nix:34:15:
```
   |
34 |   patches = [ ./sixel-256.support.patch ]
   |               ^
```
--------

Result of `nixpkgs-review pr 117943` at 9f227c8e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- crowbar
- herbstluftwm
- notion
- playonlinux
- tigervnc
- xterm

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/terminal-emulators/xterm/default.nix:17:3:
```
   |
17 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/terminal-emulators/xterm/default.nix:34:15:
```
   |
34 |   patches = [ ./sixel-256.support.patch ]
   |               ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/terminal-emulators/xterm/default.nix:17:3:
```
   |
17 |   buildInputs = [
   |   ^
```
