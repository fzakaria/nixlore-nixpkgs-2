From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix kubebuilder
Date: Fri, 06 Aug 2021 14:51:37 +0000
Message-ID: <132903.c894314952@nixpkgs.nixlore.dev>
In-Reply-To: <132903@nixpkgs.nixlore.dev>
References: <132903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132903#issuecomment-894314952
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132903` at 556159fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kubebuilder

  1 suggestion:

- warning: unused-argument

Unused argument: `installShellFiles`.
Near pkgs/applications/networking/cluster/kubebuilder/default.nix:4:3:
```
  |
4 | , installShellFiles
  |   ^
```
--------

Result of `nixpkgs-review pr 132903` at 556159fd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kubebuilder

  1 suggestion:

- warning: unused-argument

Unused argument: `installShellFiles`.
Near pkgs/applications/networking/cluster/kubebuilder/default.nix:4:3:
```
  |
4 | , installShellFiles
  |   ^
```
