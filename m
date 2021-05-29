From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix linking errors
Date: Sat, 29 May 2021 06:25:29 +0000
Message-ID: <124850.c850779575@nixpkgs.nixlore.dev>
In-Reply-To: <124850@nixpkgs.nixlore.dev>
References: <124850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124850#issuecomment-850779575
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124850` at e2b66794 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- vscode
- vscode-with-extensions
- vscodium

--------

Result of `nixpkgs-review pr 124850` at e2b66794 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- vscode
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs

  1 suggestion:

- warning: unused-argument

Unused argument: `writeShellScriptBin`.
Near pkgs/applications/editors/vscode/generic.nix:6:3:
```
  |
6 | , writeShellScriptBin
  |   ^
```
