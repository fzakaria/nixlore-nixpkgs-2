From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bftpd: 5.6 -> 5.7
Date: Thu, 13 May 2021 14:39:05 +0000
Message-ID: <122834.c840606356@nixpkgs.nixlore.dev>
In-Reply-To: <122834@nixpkgs.nixlore.dev>
References: <122834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122834#issuecomment-840606356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122834` at ed599579 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
8 |   version = "5.7";
  |   ^
```
--------

Result of `nixpkgs-review pr 122834` at ed599579 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
8 |   version = "5.7";
  |   ^
```
