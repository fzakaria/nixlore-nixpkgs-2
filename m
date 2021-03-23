From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 5.0.0 -> 5.1.1
Date: Tue, 23 Mar 2021 09:05:52 +0000
Message-ID: <117327.c804738342@nixpkgs.nixlore.dev>
In-Reply-To: <117327@nixpkgs.nixlore.dev>
References: <117327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117327#issuecomment-804738342
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117327` at 3ae466ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.r2pipe
- python39Packages.r2pipe
- radare2

  1 suggestion:

- warning: unused-argument

Unused argument: `version_commit`.
Near pkgs/development/tools/analysis/radare2/default.nix:25:5:
```
   |
25 |     version_commit, # unused
   |     ^
```
--------

Result of `nixpkgs-review pr 117327` at 3ae466ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.r2pipe
- python39Packages.r2pipe
- radare2

  1 suggestion:

- warning: unused-argument

Unused argument: `version_commit`.
Near pkgs/development/tools/analysis/radare2/default.nix:25:5:
```
   |
25 |     version_commit, # unused
   |     ^
```
