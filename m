From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epkowa: add epson perfection v600 photo
Date: Fri, 19 Mar 2021 03:55:46 +0000
Message-ID: <116812.c802532438@nixpkgs.nixlore.dev>
In-Reply-To: <116812@nixpkgs.nixlore.dev>
References: <116812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116812#issuecomment-802532438
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116812` at 67230d58 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- epkowa <https://gist.github.com/a24991ce9a413e71e4ec254ae44bf6d8>

  6 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/drivers/epkowa/default.nix:328:3:
```
    |
328 |   buildInputs = [
    |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/drivers/epkowa/default.nix:328:3:
```
    |
328 |   buildInputs = [
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/drivers/epkowa/default.nix:338:5:
```
    |
338 |     (fetchpatch {
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/drivers/epkowa/default.nix:345:5:
```
    |
345 |     ./firmware_location.patch
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/drivers/epkowa/default.nix:346:5:
```
    |
346 |     ./sscanf.patch
    |     ^
```
- warning: unused-argument

Unused argument: `patchelf`.
Near pkgs/misc/drivers/epkowa/default.nix:16:3:
```
   |
16 | , patchelf
   |   ^
```
--------

Result of `nixpkgs-review pr 116812` at 67230d58 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- epkowa <https://gist.github.com/9ca9fb551ebfe08406dd0431729bb50f>

  6 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/drivers/epkowa/default.nix:328:3:
```
    |
328 |   buildInputs = [
    |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/drivers/epkowa/default.nix:328:3:
```
    |
328 |   buildInputs = [
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/drivers/epkowa/default.nix:338:5:
```
    |
338 |     (fetchpatch {
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/drivers/epkowa/default.nix:345:5:
```
    |
345 |     ./firmware_location.patch
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/drivers/epkowa/default.nix:346:5:
```
    |
346 |     ./sscanf.patch
    |     ^
```
- warning: unused-argument

Unused argument: `patchelf`.
Near pkgs/misc/drivers/epkowa/default.nix:16:3:
```
   |
16 | , patchelf
   |   ^
```
