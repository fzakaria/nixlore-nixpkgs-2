From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] go_1_16: backport to release-20.09
Date: Wed, 17 Mar 2021 21:04:20 +0000
Message-ID: <116665.c801441831@nixpkgs.nixlore.dev>
In-Reply-To: <116665@nixpkgs.nixlore.dev>
References: <116665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116665#issuecomment-801441831
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116665` at b8d556c7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- go_1_16 <https://gist.github.com/7a63d71201233811e012839137b2e082>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/go/1.16.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
