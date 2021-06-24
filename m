From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix source name
Date: Thu, 24 Jun 2021 20:36:51 +0000
Message-ID: <127996.c867935099@nixpkgs.nixlore.dev>
In-Reply-To: <127996@nixpkgs.nixlore.dev>
References: <127996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127996#issuecomment-867935099
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127996` at 92f9f2fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- vscode
- vscode-with-extensions
- vscodium

--------

Result of `nixpkgs-review pr 127996` at 92f9f2fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
