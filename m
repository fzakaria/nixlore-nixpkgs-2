From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: remove win64 workaround to fix aarch64-darwin
Date: Sun, 28 Feb 2021 12:24:56 +0000
Message-ID: <114530.c787444177@nixpkgs.nixlore.dev>
In-Reply-To: <114530@nixpkgs.nixlore.dev>
References: <114530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114530#issuecomment-787444177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114530` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- python27
- python37

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python27:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/include/' doesn't match anything in file 'Lib/plat-atheos/regen'
substituteStream(): WARNING: pattern '/usr/include/' doesn't match anything in file 'Lib/plat-beos5/regen'
substituteStream(): WARNING: pattern '/usr/include/' doesn't match anything in file 'Lib/plat-os2emx/regen'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:114:7:
```
    |
114 |       ./use-correct-tcl-tk-on-darwin.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:128:7:
```
    |
128 |       ./2.5.2-ctypes-util-find_library.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:129:7:
```
    |
129 |       ./2.5.2-tkinter-x11.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:130:7:
```
    |
130 |       ./2.6.2-ssl-threads.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:131:7:
```
    |
131 |       ./2.6.5-export-PySignal_SetWakeupFd.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:132:7:
```
    |
132 |       ./2.6.5-FD_SETSIZE.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:133:7:
```
    |
133 |       ./2.6.5-ncurses-abi6.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:134:7:
```
    |
134 |       ./2.7.3-dbm.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:135:7:
```
    |
135 |       ./2.7.3-dylib.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:136:7:
```
    |
136 |       ./2.7.3-getpath-exe-extension.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:137:7:
```
    |
137 |       ./2.7.3-no-libm.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:147:7:
```
    |
147 |       ./cross-compile.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/include/' doesn't match anything in file 'Lib/plat-atheos/regen'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/include/' doesn't match anything in file 'Lib/plat-beos5/regen'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/include/' doesn't match anything in file 'Lib/plat-os2emx/regen'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python37:

warning: attribute-typo
A likely typo in `CPPFLAGS` argument was found, did you mean `CFLAGS` or `CXXFLAGS`?

Near pkgs/development/interpreters/python/cpython/default.nix:240:3:
```
    |
240 |   CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
