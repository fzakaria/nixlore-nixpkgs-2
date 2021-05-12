From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gencfsm: 1.8.19 -> 1.9
Date: Wed, 12 May 2021 11:10:01 +0000
Message-ID: <122698.c839685930@nixpkgs.nixlore.dev>
In-Reply-To: <122698@nixpkgs.nixlore.dev>
References: <122698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122698#issuecomment-839685930
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122698` at f4511593 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gencfsm

  7 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/security/gencfsm/default.nix:15:3:
```
   |
15 |   buildInputs = [ autoconf automake intltool libtool vala glib encfs
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/security/gencfsm/default.nix:15:3:
```
   |
15 |   buildInputs = [ autoconf automake intltool libtool vala glib encfs
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

wrapGAppsHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/security/gencfsm/default.nix:15:3:
```
   |
15 |   buildInputs = [ autoconf automake intltool libtool vala glib encfs
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/security/gencfsm/default.nix:19:15:
```
   |
19 |   patches = [ ./makefile-mkdir.patch ];
   |               ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/security/gencfsm/default.nix:15:3:
```
   |
15 |   buildInputs = [ autoconf automake intltool libtool vala glib encfs
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

vala is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/security/gencfsm/default.nix:15:3:
```
   |
15 |   buildInputs = [ autoconf automake intltool libtool vala glib encfs
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

intltool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/security/gencfsm/default.nix:15:3:
```
   |
15 |   buildInputs = [ autoconf automake intltool libtool vala glib encfs
   |   ^
```
