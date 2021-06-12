From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-import: 3.1 -> 3.2
Date: Sat, 12 Jun 2021 23:56:16 +0000
Message-ID: <126717.c860127683@nixpkgs.nixlore.dev>
In-Reply-To: <126717@nixpkgs.nixlore.dev>
References: <126717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126717#issuecomment-860127683
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126717` at 52d50b05 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- passExtensions.pass-import

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/security/pass/extensions/import.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/security/pass/extensions/import.nix:7:3:
```
  |
7 | , makeWrapper
  |   ^
```
--------

Result of `nixpkgs-review pr 126717` at 52d50b05 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- passExtensions.pass-import

  2 suggestions:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/security/pass/extensions/import.nix:7:3:
```
  |
7 | , makeWrapper
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/security/pass/extensions/import.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
