From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matomo: 4.3.1 -> 4.4.1
Date: Sun, 15 Aug 2021 19:39:02 +0000
Message-ID: <134111.c899100110@nixpkgs.nixlore.dev>
In-Reply-To: <134111@nixpkgs.nixlore.dev>
References: <134111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134111#issuecomment-899100110
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134111` at ef0b3304 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- matomo
- matomo-beta

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/servers/web-apps/matomo/default.nix:25:16:
```
   |
25 |         inherit name;
   |                ^
```
Near pkgs/servers/web-apps/matomo/default.nix:26:9:
```
   |
26 |         version = fullVersion;
   |         ^
```
--------

Result of `nixpkgs-review pr 134111` at ef0b3304 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- matomo
- matomo-beta

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/servers/web-apps/matomo/default.nix:25:16:
```
   |
25 |         inherit name;
   |                ^
```
Near pkgs/servers/web-apps/matomo/default.nix:26:9:
```
   |
26 |         version = fullVersion;
   |         ^
```
