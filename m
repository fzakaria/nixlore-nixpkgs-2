From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/udev: allow marking firmware as not compressible
Date: Wed, 05 Oct 2022 21:36:31 +0000
Message-ID: <194063.r1132077319@nixpkgs.nixlore.dev>
In-Reply-To: <194063@nixpkgs.nixlore.dev>
References: <194063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194063#pullrequestreview-1132077319
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rebased with nixpkgs-unstable and tested on my own system:
```console
[    5.124749] NVRM: loading NVIDIA UNIX Open Kernel Module for x86_64  515.76  Release Build  (nixbld@)  Sun Oct  2 22:21:17 UTC 2022
[    5.593178] nvidia-modeset: Loading NVIDIA UNIX Open Kernel Mode Setting Driver for x86_64  515.76  Release Build  (nixbld@)  Sun Oct  2 22:21:44 UTC 2022
```

Booted, spawned my Wayland session and ran vkcube without issues.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
