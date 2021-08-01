From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phosh: 0.12.0 -> 0.12.1, phoc: 0.7.1 -> 0.8.0
Date: Sun, 01 Aug 2021 22:16:43 +0000
Message-ID: <132354.c890595584@nixpkgs.nixlore.dev>
In-Reply-To: <132354@nixpkgs.nixlore.dev>
References: <132354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132354#issuecomment-890595584
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132354` at acbf47a2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- phoc
- phosh

--------

Result of `nixpkgs-review pr 132354` at acbf47a2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- phoc
- phosh

  1 suggestion:

- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/applications/window-managers/phosh/default.nix:27:3:
```
   |
27 | , writeText
   |   ^
```
