From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sequoia: fix build by providing correct libclang output
Date: Tue, 18 May 2021 02:18:23 +0000
Message-ID: <123424.c842773318@nixpkgs.nixlore.dev>
In-Reply-To: <123424@nixpkgs.nixlore.dev>
References: <123424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123424#issuecomment-842773318
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123424` at 885ad4d7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- tests.trivial

  2 packages built successfully:

- sequoia (python38Packages.sequoia)
- python39Packages.sequoia

  2 suggestions:

- warning: unused-argument

Unused argument: `glib`.
Near pkgs/tools/security/sequoia/default.nix:13:3:
```
   |
13 | , glib
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/sequoia/default.nix:105:5:
```
    |
105 |     license = licenses.gpl3;
    |     ^
```
--------

Result of `nixpkgs-review pr 123424` at 885ad4d7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sequoia (python38Packages.sequoia)
- python39Packages.sequoia

  1 suggestion:

- warning: unused-argument

Unused argument: `glib`.
Near pkgs/tools/security/sequoia/default.nix:13:3:
```
   |
13 | , glib
   |   ^
```
