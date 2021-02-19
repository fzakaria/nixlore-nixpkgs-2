From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python36: 3.6.12 -> 3.6.13; python37: 3.7.9 -> 3.7.10; python27/38/39/310: fix CVE-2021-3177
Date: Fri, 19 Feb 2021 09:31:17 +0000
Message-ID: <113659.c781954420@nixpkgs.nixlore.dev>
In-Reply-To: <113659@nixpkgs.nixlore.dev>
References: <113659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113659#issuecomment-781954420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113659` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages built:

- home-assistant
- python27
- python310
- python36
- python37
- python38
- python39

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

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:107:7:
```
    |
107 |       ./use-correct-tcl-tk-on-darwin.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:121:7:
```
    |
121 |       ./2.5.2-ctypes-util-find_library.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:122:7:
```
    |
122 |       ./2.5.2-tkinter-x11.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:123:7:
```
    |
123 |       ./2.6.2-ssl-threads.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:124:7:
```
    |
124 |       ./2.6.5-export-PySignal_SetWakeupFd.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:125:7:
```
    |
125 |       ./2.6.5-FD_SETSIZE.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:126:7:
```
    |
126 |       ./2.6.5-ncurses-abi6.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:127:7:
```
    |
127 |       ./2.7.3-dbm.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:128:7:
```
    |
128 |       ./2.7.3-dylib.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:129:7:
```
    |
129 |       ./2.7.3-getpath-exe-extension.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:130:7:
```
    |
130 |       ./2.7.3-no-libm.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/python/cpython/2.7/default.nix:140:7:
```
    |
140 |       ./cross-compile.patch
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python310:

A likely typo in `CPPFLAGS` argument was found, did you mean `CFLAGS` or `CXXFLAGS`?

Near pkgs/development/interpreters/python/cpython/default.nix:240:3:
```
    |
240 |   CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md

python36:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''/bin/sh'' doesn't match anything in file 'Lib/subprocess.py'
```
Please check the offending substituteInPlace for typos or changes in source.

A likely typo in `CPPFLAGS` argument was found, did you mean `CFLAGS` or `CXXFLAGS`?

Near pkgs/development/interpreters/python/cpython/default.nix:240:3:
```
    |
240 |   CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md

python37:

A likely typo in `CPPFLAGS` argument was found, did you mean `CFLAGS` or `CXXFLAGS`?

Near pkgs/development/interpreters/python/cpython/default.nix:240:3:
```
    |
240 |   CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md

python38:

A likely typo in `CPPFLAGS` argument was found, did you mean `CFLAGS` or `CXXFLAGS`?

Near pkgs/development/interpreters/python/cpython/default.nix:240:3:
```
    |
240 |   CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md

python39:

A likely typo in `CPPFLAGS` argument was found, did you mean `CFLAGS` or `CXXFLAGS`?

Near pkgs/development/interpreters/python/cpython/default.nix:240:3:
```
    |
240 |   CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
