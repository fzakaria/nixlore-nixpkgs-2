From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yambar: 1.6.2 -> 1.7.0
Date: Sun, 12 Sep 2021 15:35:49 +0000
Message-ID: <137537.c917658703@nixpkgs.nixlore.dev>
In-Reply-To: <137537@nixpkgs.nixlore.dev>
References: <137537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137537#issuecomment-917658703
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137537` at 12259ba1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- yambar
- yambar-wayland

--------

Result of `nixpkgs-review pr 137537` at 12259ba1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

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
