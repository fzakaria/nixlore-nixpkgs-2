From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: 4.4 -> 4.5
Date: Sun, 29 Aug 2021 21:47:00 +0000
Message-ID: <136120.c907879730@nixpkgs.nixlore.dev>
In-Reply-To: <136120@nixpkgs.nixlore.dev>
References: <136120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136120#issuecomment-907879730
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136120` at 7b096d5a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- hash-slinger
- libreswan

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/networking/libreswan/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
