From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: 1.7.3 -> 1.7.4
Date: Fri, 11 Jun 2021 20:36:16 +0000
Message-ID: <126616.c859898041@nixpkgs.nixlore.dev>
In-Reply-To: <126616@nixpkgs.nixlore.dev>
References: <126616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126616#issuecomment-859898041
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126616` at 9b794eb2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- krunner-pass
- pass
- pass-nodmenu
- pass-wayland
- passExtensions.pass-audit
- passExtensions.pass-import
- qtpass
- rofi-pass

  3 suggestions:

- warning: unused-argument

Unused argument: `symlinkJoin`.
Near pkgs/tools/security/pass/default.nix:3:49:
```
  |
3 | , which, procps , qrencode , makeWrapper, pass, symlinkJoin
  |                                                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/pass/default.nix:67:5:
```
   |
67 |     ./set-correct-program-name-for-sleep.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/pass/default.nix:68:5:
```
   |
68 |     ./extension-dir.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 126616` at 9b794eb2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- krunner-pass
- pass
- pass-nodmenu
- pass-wayland
- passExtensions.pass-audit
- passExtensions.pass-import
- passff-host
- qtpass
- rofi-pass

  3 suggestions:

- warning: unused-argument

Unused argument: `symlinkJoin`.
Near pkgs/tools/security/pass/default.nix:3:49:
```
  |
3 | , which, procps , qrencode , makeWrapper, pass, symlinkJoin
  |                                                 ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/pass/default.nix:68:5:
```
   |
68 |     ./extension-dir.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/pass/default.nix:67:5:
```
   |
67 |     ./set-correct-program-name-for-sleep.patch
   |     ^
```
