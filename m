From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 03:07:47 +0000
Message-ID: <121226.c829763671@nixpkgs.nixlore.dev>
In-Reply-To: <121226@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#issuecomment-829763671
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121226` at adc39f01 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- phoc
- phosh

--------

Result of `nixpkgs-review pr 121226` at adc39f01 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- phoc
- phosh

  7 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/phoc/default.nix:27:7:
```
   |
27 |       ./0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch
   |       ^
```
- warning: unused-argument

Unused argument: `squeekboard`.
Near pkgs/applications/window-managers/phosh/default.nix:25:3:
```
   |
25 | , squeekboard
   |   ^
```
- warning: unused-argument

Unused argument: `makeDesktopItem`.
Near pkgs/applications/window-managers/phosh/default.nix:31:3:
```
   |
31 | , makeDesktopItem
   |   ^
```
- warning: unused-argument

Unused argument: `dbus`.
Near pkgs/applications/misc/phoc/default.nix:14:3:
```
   |
14 | , dbus
   |   ^
```
- warning: unused-argument

Unused argument: `git`.
Near pkgs/applications/window-managers/phosh/default.nix:29:3:
```
   |
29 | , git
   |   ^
```
- warning: unused-argument

Unused argument: `cmake`.
Near pkgs/applications/misc/phoc/default.nix:15:3:
```
   |
15 | , cmake
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/phoc/default.nix:28:7:
```
   |
28 |       ./0002-stop-including-eglmesaext-h.patch
   |       ^
```
