From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: init at 1.10.2
Date: Thu, 03 Jun 2021 06:35:38 +0000
Message-ID: <125466.c853608721@nixpkgs.nixlore.dev>
In-Reply-To: <125466@nixpkgs.nixlore.dev>
References: <125466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125466#issuecomment-853608721
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125466` at f8a18f13 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hydra

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/applications/misc/hydra/default.nix:18:3:
```
   |
18 |   buildFlags = [ "-tags sqlite" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 125466` at f8a18f13 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hydra

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`buildFlags` cannot contain spaces, please use `buildFlagsArray` in Bash.

Near pkgs/applications/misc/hydra/default.nix:18:3:
```
   |
18 |   buildFlags = [ "-tags sqlite" ];
   |   ^
```
