From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.27.0 -> 1.35.0
Date: Wed, 07 Apr 2021 02:10:54 +0000
Message-ID: <118702.c814549394@nixpkgs.nixlore.dev>
In-Reply-To: <118702@nixpkgs.nixlore.dev>
References: <118702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118702#issuecomment-814549394
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118702` at 3a6c4072 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- conan

  6 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cryptography>=1.3.4, <2.4.0' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:101:0:
```
    |
101 |     description = "Decentralized and portable C/C++ package manager";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PyYAML>=3.11, <3.14.0' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:101:0:
```
    |
101 |     description = "Decentralized and portable C/C++ package manager";
    | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/tools/build-managers/conan/default.nix:1:59:
```
  |
1 | { lib, stdenv, python3, fetchFromGitHub, git, pkg-config, fetchpatch }:
  |                                                           ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyOpenSSL>=16.0.0, <19.0.0' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:101:0:
```
    |
101 |     description = "Decentralized and portable C/C++ package manager";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'idna==2.6' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:101:0:
```
    |
101 |     description = "Decentralized and portable C/C++ package manager";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'six>=1.10.0,<=1.14.0' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:101:0:
```
    |
101 |     description = "Decentralized and portable C/C++ package manager";
    | ^
```
--------

Result of `nixpkgs-review pr 118702` at 3a6c4072 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- conan

  6 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'six>=1.10.0,<=1.14.0' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:101:0:
```
    |
101 |     description = "Decentralized and portable C/C++ package manager";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'PyYAML>=3.11, <3.14.0' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:101:0:
```
    |
101 |     description = "Decentralized and portable C/C++ package manager";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyOpenSSL>=16.0.0, <19.0.0' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:101:0:
```
    |
101 |     description = "Decentralized and portable C/C++ package manager";
    | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/tools/build-managers/conan/default.nix:1:59:
```
  |
1 | { lib, stdenv, python3, fetchFromGitHub, git, pkg-config, fetchpatch }:
  |                                                           ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cryptography>=1.3.4, <2.4.0' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:101:0:
```
    |
101 |     description = "Decentralized and portable C/C++ package manager";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'idna==2.6' doesn't match anything in file 'conans/requirements.txt'
Near pkgs/development/tools/build-managers/conan/default.nix:101:0:
```
    |
101 |     description = "Decentralized and portable C/C++ package manager";
    | ^
```
