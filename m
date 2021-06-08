From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usql: init at 0.9.1
Date: Tue, 08 Jun 2021 13:49:52 +0000
Message-ID: <126207.c856785412@nixpkgs.nixlore.dev>
In-Reply-To: <126207@nixpkgs.nixlore.dev>
References: <126207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126207#issuecomment-856785412
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126207` at c31b3732 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- usql <https://gist.github.com/6e9a1fc4a15185b45e4259780906b7db>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126207` at c31b3732 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- usql

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/misc/usql/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
