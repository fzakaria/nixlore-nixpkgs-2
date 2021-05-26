From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: replace LD_LIBRARY_PATH wrapper with patchelf
Date: Wed, 26 May 2021 16:53:22 +0000
Message-ID: <124513.c848943463@nixpkgs.nixlore.dev>
In-Reply-To: <124513@nixpkgs.nixlore.dev>
References: <124513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124513#issuecomment-848943463
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124513` at cf199b9f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- podman
- podman-unwrapped

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/virtualization/podman/default.nix:30:5:
```
   |
30 |     ./remove-unconfigured-runtime-warn.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 124513` at cf199b9f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- podman
- podman-unwrapped

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/virtualization/podman/default.nix:30:5:
```
   |
30 |     ./remove-unconfigured-runtime-warn.patch
   |     ^
```
