From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libpciaccess: fix pci.ids lookups at runtime
Date: Sun, 19 Mar 2023 06:51:12 +0000
Message-ID: <221885.c1475128414@nixpkgs.nixlore.dev>
In-Reply-To: <221885@nixpkgs.nixlore.dev>
References: <221885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221885#issuecomment-1475128414
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an unrelated error from `nix run nixpkgs#nixpkgs-review pr 221885`

```
error: Function called without required argument "utillinux" at /home/gabriel/.cache/nixpkgs-review/pr-221885/nixpkgs/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix:16, did you mean "util-linux"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --no-allow-import-from-derivation --expr (import /nix/store/0gc4pxnrmxihkfmv4jjmmvqrpmbb42q0-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpsyqx63l0; }) failed to run, /tmp/tmpsyqx63l0 was stored inspection
```
