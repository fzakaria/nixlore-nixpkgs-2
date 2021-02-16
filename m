From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Tue, 16 Feb 2021 15:26:18 +0000
Message-ID: <113317.c779910238@nixpkgs.nixlore.dev>
In-Reply-To: <113317@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#issuecomment-779910238
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113317` at c38c471f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- postrunner

  1 suggestion:

- warning: unused-argument

Unused argument: `bundlerUpdateScript`.
Near pkgs/applications/misc/postrunner/default.nix:1:20:
```
  |
1 | { lib, bundlerApp, bundlerUpdateScript }:
  |                    ^
```
--------

Result of `nixpkgs-review pr 113317` at c38c471f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- postrunner

  1 suggestion:

- warning: unused-argument

Unused argument: `bundlerUpdateScript`.
Near pkgs/applications/misc/postrunner/default.nix:1:20:
```
  |
1 | { lib, bundlerApp, bundlerUpdateScript }:
  |                    ^
```
