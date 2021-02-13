From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: update jdk to lts
Date: Sat, 13 Feb 2021 21:55:42 +0000
Message-ID: <113039.c778683542@nixpkgs.nixlore.dev>
In-Reply-To: <113039@nixpkgs.nixlore.dev>
References: <113039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113039#issuecomment-778683542
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113039` at b7e06796 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- erlang_javac <https://gist.github.com/5df5fb0bc59c134d7df7008448dd0356>
- erlang_odbc_javac <https://gist.github.com/ff4d7de8a7e0779cbfd402a706cb9ad3>

  2 suggestions:

- warning: unused-argument

Unused argument: `rev`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:12:3:
```
   |
12 | , rev ? "OTP-${version}"
   |   ^
```
- warning: unused-argument

Unused argument: `sha256`.
Near pkgs/development/interpreters/erlang/generic-builder.nix:11:3:
```
   |
11 | , sha256 ? null
   |   ^
```
