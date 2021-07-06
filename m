From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openenclave: init at 0.14.0
Date: Tue, 06 Jul 2021 18:32:30 +0000
Message-ID: <129388.c874989768@nixpkgs.nixlore.dev>
In-Reply-To: <129388@nixpkgs.nixlore.dev>
References: <129388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129388#issuecomment-874989768
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129388` at 1125b3d3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openenclave-sgx

  1 suggestion:

- warning: unused-argument

Unused argument: `libcxx`.
Near pkgs/development/libraries/openenclave/default.nix:8:3:
```
  |
8 | , libcxx
  |   ^
```
