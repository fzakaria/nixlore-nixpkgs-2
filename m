From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.uvloop: does not build under qemu for aarch64
Date: Thu, 05 Jun 2025 09:34:04 +0000
Message-ID: <240691.c2943454552@nixpkgs.nixlore.dev>
In-Reply-To: <240691@nixpkgs.nixlore.dev>
References: <240691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240691#issuecomment-2943454552
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK hydra builds on 'actual' aarch64 builders, not via qemu, so indeed it wouldn't have the issue.

I just checked and I still see the issue with `nix-build '<nixpkgs>' --argstr system aarch64-linux -A python3Packages.uvloop --check` on nixos-unstable at 910796cabe436259a29a72e8d3f5e180fc6dfacc
