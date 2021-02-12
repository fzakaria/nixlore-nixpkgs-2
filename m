From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agate: 2.4.1 -> 2.5.0
Date: Fri, 12 Feb 2021 17:22:22 +0000
Message-ID: <112922.c778328627@nixpkgs.nixlore.dev>
In-Reply-To: <112922@nixpkgs.nixlore.dev>
References: <112922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112922#issuecomment-778328627
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112922` at 5050ed3f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- agate <https://gist.github.com/e2c7996ea795674cb54ffaa74a58414a>

  1 suggestion:

- warning: unused-argument

Unused argument: `installShellFiles`.
Near pkgs/servers/gemini/agate/default.nix:1:39:
```
  |
1 | { lib, fetchFromGitHub, rustPlatform, installShellFiles }:
  |                                       ^
```
