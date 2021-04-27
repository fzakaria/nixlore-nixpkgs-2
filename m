From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-agent: use the fixed lsb-release instead of workarounds
Date: Tue, 27 Apr 2021 21:52:47 +0000
Message-ID: <120938.c827961135@nixpkgs.nixlore.dev>
In-Reply-To: <120938@nixpkgs.nixlore.dev>
References: <120938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120938#issuecomment-827961135
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120938` at 7432dcd0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ssm-agent <https://gist.github.com/1e1367c16e69e0957907244f6e31882c>

  1 suggestion:

- warning: unused-argument

Unused argument: `writeShellScriptBin`.
Near pkgs/applications/networking/cluster/ssm-agent/default.nix:2:3:
```
  |
2 | , writeShellScriptBin
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120938` at 7432dcd0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- megasync <https://gist.github.com/4cb8fd7bbb9b5d8acd221a2ce68dec94>
- ssm-agent <https://gist.github.com/8b19a7f9923a3e352ee9ee5134724907>

  1 suggestion:

- warning: unused-argument

Unused argument: `writeShellScriptBin`.
Near pkgs/applications/networking/cluster/ssm-agent/default.nix:2:3:
```
  |
2 | , writeShellScriptBin
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
