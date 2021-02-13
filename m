From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agate: 2.5.0 -> 2.5.2
Date: Sat, 13 Feb 2021 07:36:11 +0000
Message-ID: <112973.c778577443@nixpkgs.nixlore.dev>
In-Reply-To: <112973@nixpkgs.nixlore.dev>
References: <112973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112973#issuecomment-778577443
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112973` at 025aa4b5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- agate <https://gist.github.com/b35cd9eaa121e3375efaa36c26b35546>

  1 suggestion:

- warning: unused-argument

Unused argument: `installShellFiles`.
Near pkgs/servers/gemini/agate/default.nix:1:47:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, installShellFiles, Security }:
  |                                               ^
```
