From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.onnx: 1.9.0 -> 1.10.1
Date: Sun, 22 Aug 2021 23:33:29 +0000
Message-ID: <135257.c903348352@nixpkgs.nixlore.dev>
In-Reply-To: <135257@nixpkgs.nixlore.dev>
References: <135257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135257#issuecomment-903348352
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135257` at 53fc905a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.onnx
- python39Packages.onnx

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/onnx/default.nix:4:3:
```
  |
4 | , pythonOlder
  |   ^
```
--------

Result of `nixpkgs-review pr 135257` at 53fc905a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.onnx
- python39Packages.onnx

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/onnx/default.nix:4:3:
```
  |
4 | , pythonOlder
  |   ^
```
