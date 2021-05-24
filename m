From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Mon, 24 May 2021 06:22:28 +0000
Message-ID: <124215.c846783348@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-846783348
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if its related but as mentioned [here](https://github.com/NixOS/nixpkgs/issues/107216#issuecomment-754860025) when I encounter this issue the result of `nix show-config | grep sandbox-paths` is `sandbox-paths =` (empty value). If I rollback to a previous generation it fixes the issue and indeed `nix show-config | grep sandbox-paths` yields `sandbox-paths = /bin/sh=/nix/store/br5d32rv4y1qpm3bibwwn7birmpjf0hk-busybox-static-x86_64-unknown-linux-musl-1.32.1/bin/busybox`.
