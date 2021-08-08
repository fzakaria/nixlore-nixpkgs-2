From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yambar: update to use fetchFromGitea; format and split into individual backends
Date: Sun, 08 Aug 2021 04:29:10 +0000
Message-ID: <133083.c894741305@nixpkgs.nixlore.dev>
In-Reply-To: <133083@nixpkgs.nixlore.dev>
References: <133083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133083#issuecomment-894741305
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133083` at bc520477 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- nixos-install-tools
- yambar
- yambar-wayland

--------

Result of `nixpkgs-review pr 133083` at bc520477 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- nixos-install-tools
- yambar
- yambar-wayland

  1 suggestion:

- warning: unused-argument

Unused argument: `libxcb`.
Near pkgs/applications/misc/yambar/default.nix:21:3:
```
   |
21 | , libxcb
   |   ^
```
