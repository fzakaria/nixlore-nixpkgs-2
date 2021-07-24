From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bftpd: 5.7 -> 5.9
Date: Sat, 24 Jul 2021 03:44:24 +0000
Message-ID: <131230.c885994268@nixpkgs.nixlore.dev>
In-Reply-To: <131230@nixpkgs.nixlore.dev>
References: <131230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131230#issuecomment-885994268
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131230` at cf7232d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bftpd

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/servers/ftp/bftpd/default.nix:7:3:
```
  |
7 |   name = "${pname}-${version}";
  |   ^
```
Near pkgs/servers/ftp/bftpd/default.nix:8:3:
```
  |
8 |   version = "5.9";
  |   ^
```
--------

Result of `nixpkgs-review pr 131230` at cf7232d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bftpd

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/servers/ftp/bftpd/default.nix:7:3:
```
  |
7 |   name = "${pname}-${version}";
  |   ^
```
Near pkgs/servers/ftp/bftpd/default.nix:8:3:
```
  |
8 |   version = "5.9";
  |   ^
```
