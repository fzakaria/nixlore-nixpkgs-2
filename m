From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] go_1_16: 1.16.2 -> 1.16.5
Date: Mon, 28 Jun 2021 03:36:06 +0000
Message-ID: <128442.c869325195@nixpkgs.nixlore.dev>
In-Reply-To: <128442@nixpkgs.nixlore.dev>
References: <128442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128442#issuecomment-869325195
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128442` at ef2a4082 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- go_1_16
- minio

--------

Result of `nixpkgs-review pr 128442` at ef2a4082 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- go_1_16
- minio

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/go/1.16.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
