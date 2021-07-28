From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-compute-engine: 20190124 -> 20200113.0
Date: Wed, 28 Jul 2021 12:31:36 +0000
Message-ID: <131761.c888270345@nixpkgs.nixlore.dev>
In-Reply-To: <131761@nixpkgs.nixlore.dev>
References: <131761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131761#issuecomment-888270345
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131761` at 8068d94d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- google-compute-engine (python39Packages.google-compute-engine)
- python38Packages.google-compute-engine

  1 suggestion:

- warning: unused-argument

Unused argument: `systemd`.
Near pkgs/tools/virtualization/google-compute-engine/default.nix:6:3:
```
  |
6 | , systemd
  |   ^
```
--------

Result of `nixpkgs-review pr 131761` at 52eaee68 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- google-cloud-sdk-gce
- google-compute-engine (python39Packages.google-compute-engine)
- python38Packages.google-compute-engine
