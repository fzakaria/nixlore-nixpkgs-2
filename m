From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.0.0 -> 1.0.1
Date: Fri, 16 Jul 2021 16:53:13 +0000
Message-ID: <130379.c881585237@nixpkgs.nixlore.dev>
In-Reply-To: <130379@nixpkgs.nixlore.dev>
References: <130379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130379#issuecomment-881585237
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130379` at cfe4ba2b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
