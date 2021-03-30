From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitjacker: 0.0.3 -> 0.1.0
Date: Tue, 30 Mar 2021 12:19:30 +0000
Message-ID: <118053.c810174605@nixpkgs.nixlore.dev>
In-Reply-To: <118053@nixpkgs.nixlore.dev>
References: <118053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118053#issuecomment-810174605
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118053` at dadaadc7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitjacker

  1 suggestion:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- git-2.30.1

Near pkgs/tools/security/gitjacker/default.nix:23:3:
```
   |
23 |   checkInputs = [ git ];
   |   ^
```
Near pkgs/tools/security/gitjacker/default.nix:21:3:
```
   |
21 |   propagatedBuildInputs = [ git ];
   |   ^
```
--------

Result of `nixpkgs-review pr 118053` at dadaadc7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gitjacker

  1 suggestion:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- git-2.30.1

Near pkgs/tools/security/gitjacker/default.nix:23:3:
```
   |
23 |   checkInputs = [ git ];
   |   ^
```
Near pkgs/tools/security/gitjacker/default.nix:21:3:
```
   |
21 |   propagatedBuildInputs = [ git ];
   |   ^
```
