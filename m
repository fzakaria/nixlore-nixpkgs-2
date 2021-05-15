From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmwaw: 0.3.18 -> 0.3.19
Date: Sat, 15 May 2021 06:00:28 +0000
Message-ID: <123061.c841606796@nixpkgs.nixlore.dev>
In-Reply-To: <123061@nixpkgs.nixlore.dev>
References: <123061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123061#issuecomment-841606796
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123061` at 777c73d7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
