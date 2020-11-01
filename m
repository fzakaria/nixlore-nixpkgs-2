From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrsh: 2020-01-08 -> 2020-07-27 etc.
Date: Sun, 01 Nov 2020 01:40:36 +0000
Message-ID: <101910.c720013451@nixpkgs.nixlore.dev>
In-Reply-To: <101910@nixpkgs.nixlore.dev>
References: <101910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101910#issuecomment-720013451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101910` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mrsh
```
Compiler for C supports arguments -Wno-unused-parameter -Wunused-parameter: YES
Compiler for C supports arguments -Wno-unused-result -Wunused-result: YES
Compiler for C supports arguments -Wno-format-overflow -Wformat-overflow: YES
Library readline found: YES
Checking for function "rl_replace_line" with dependency -lreadline: YES
Checking if "-Wl,--version-script" links: NO
Compiler for C supports link arguments -Wl,-exported_symbols_list /private/tmp/nix-build-mrsh-2020-07-27.drv-0/source/libmrsh.darwin.sym: NO

meson.build:71:1: ERROR: Problem encountered: Linker doesn't support --version-script or -exported_symbols_list

A full log can be found at /private/tmp/nix-build-mrsh-2020-07-27.drv-0/source/build/meson-logs/meson-log.txt
```
