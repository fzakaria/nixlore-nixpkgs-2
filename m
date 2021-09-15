From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: save as root fixed
Date: Wed, 15 Sep 2021 01:21:39 +0000
Message-ID: <137912.c919623859@nixpkgs.nixlore.dev>
In-Reply-To: <137912@nixpkgs.nixlore.dev>
References: <137912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137912#issuecomment-919623859
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137912` at dfddd8a3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- vscode
- vscode-with-extensions
- vscodium

--------

Result of `nixpkgs-review pr 137912` at dfddd8a3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- vscode
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs

  1 suggestion:

- warning: unused-argument

Unused argument: `writeShellScriptBin`.
Near pkgs/applications/editors/vscode/generic.nix:5:3:
```
  |
5 | , writeShellScriptBin
  |   ^
```
