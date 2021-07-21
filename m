From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmwaw: 0.3.19 -> 0.3.20
Date: Wed, 21 Jul 2021 15:27:20 +0000
Message-ID: <130907.c884280142@nixpkgs.nixlore.dev>
In-Reply-To: <130907@nixpkgs.nixlore.dev>
References: <130907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130907#issuecomment-884280142
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130907` at 31ecc456 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odpdown

  6 packages skipped due to time constraints:

- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- unoconv

  1 package built successfully:

- libmwaw

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/libraries/libmwaw/default.nix:19:14:
```
   |
19 |   inherit (s) name version;
   |              ^
```
Near pkgs/development/libraries/libmwaw/default.nix:19:14:
```
   |
19 |   inherit (s) name version;
   |              ^
```
--------

Result of `nixpkgs-review pr 130907` at 31ecc456 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odpdown

  6 packages skipped due to time constraints:

- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- unoconv

  1 package built successfully:

- libmwaw
