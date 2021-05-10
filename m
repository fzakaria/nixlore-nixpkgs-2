From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.0.0-rc93 -> 1.0.0-rc94
Date: Mon, 10 May 2021 15:13:46 +0000
Message-ID: <122459.c836822529@nixpkgs.nixlore.dev>
In-Reply-To: <122459@nixpkgs.nixlore.dev>
References: <122459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122459#issuecomment-836822529
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122459` at 653fa52a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- buildah
- cri-o
- hercules-ci-agent
- ignite
- k3s
- nvidia-podman
- podman
- runc

  1 suggestion:

- warning: unused-argument

Unused argument: `apparmor-parser`.
Near pkgs/applications/virtualization/runc/default.nix:9:3:
```
  |
9 | , apparmor-parser
  |   ^
```
--------

Result of `nixpkgs-review pr 122459` at 653fa52a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- buildah
- cri-o
- hercules-ci-agent
- ignite
- k3s
- podman
- runc
