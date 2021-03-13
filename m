From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: init at unstable-2021-03-09
Date: Sat, 13 Mar 2021 23:12:45 +0000
Message-ID: <116253.c798800064@nixpkgs.nixlore.dev>
In-Reply-To: <116253@nixpkgs.nixlore.dev>
References: <116253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116253#issuecomment-798800064
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116253` at c593f1d3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (new failures):

- squeekboard <https://gist.github.com/465556308f2028d1aff9561f8d84e627>

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/applications/accessibility/squeekboard/default.nix:15:3:
```
   |
15 | , makeWrapper
   |   ^
```
--------

Result of `nixpkgs-review pr 116253` at c593f1d3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build (new failures):

- squeekboard <https://gist.github.com/7e03e16c7b7534648ffdbcd9953c8e99>

  1 suggestion:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/applications/accessibility/squeekboard/default.nix:15:3:
```
   |
15 | , makeWrapper
   |   ^
```
