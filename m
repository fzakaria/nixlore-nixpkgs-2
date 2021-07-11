From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-qr: init at 0.1.0
Date: Sun, 11 Jul 2021 05:20:12 +0000
Message-ID: <129908.c877743449@nixpkgs.nixlore.dev>
In-Reply-To: <129908@nixpkgs.nixlore.dev>
References: <129908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129908#issuecomment-877743449
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129908` at 0eecda5a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- quill-qr

  4 suggestions:

- warning: unused-argument

Unused argument: `bash`.
Near pkgs/tools/security/quill-qr/default.nix:1:3:
```
  |
1 | { bash
  |   ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/tools/security/quill-qr/default.nix:41:3:
```
   |
41 |   fixupPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/quill-qr/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/tools/security/quill-qr/default.nix:47:3:
```
   |
47 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 129908` at 0eecda5a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- quill-qr

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/quill-qr/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/tools/security/quill-qr/default.nix:41:3:
```
   |
41 |   fixupPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `bash`.
Near pkgs/tools/security/quill-qr/default.nix:1:3:
```
  |
1 | { bash
  |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/tools/security/quill-qr/default.nix:47:3:
```
   |
47 |   meta = {
   |   ^
```
