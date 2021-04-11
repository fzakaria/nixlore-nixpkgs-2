From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 5.44 -> 6.00
Date: Sun, 11 Apr 2021 22:54:07 +0000
Message-ID: <119189.c817386741@nixpkgs.nixlore.dev>
In-Reply-To: <119189@nixpkgs.nixlore.dev>
References: <119189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119189#issuecomment-817386741
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119189` at 138d7423 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- caffeine-ng
- lumina.lumina
- xscreensaver
- xsecurelock

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

intltool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/screensavers/xscreensaver/default.nix:19:3:
```
   |
19 |   buildInputs = [
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/screensavers/xscreensaver/default.nix:19:3:
```
   |
19 |   buildInputs = [
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/misc/screensavers/xscreensaver/default.nix:44:3:
```
   |
44 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 119189` at 138d7423 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- caffeine-ng
- lumina.lumina
- xscreensaver
- xsecurelock
