From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Sat, 03 Oct 2020 12:48:49 +0000
Message-ID: <95194.c703098495@nixpkgs.nixlore.dev>
In-Reply-To: <95194@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#issuecomment-703098495
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/c8ccfdb5f4a59d371eb589308679b55783b393b8/nixos/modules/installer/tools/nixos-install.sh#L155-L157

This builds the flake in `/nix` instead of `/mnt/nix`, which makes `nixos-install` run out of memory for me on a live CD.

It doesn't seem like `nix build` has something like a `--store` flag, should I open a separate issue?
