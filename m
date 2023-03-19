From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gam: 6.25 -> 6.58
Date: Sun, 19 Mar 2023 06:44:52 +0000
Message-ID: <221888.c1475127370@nixpkgs.nixlore.dev>
In-Reply-To: <221888@nixpkgs.nixlore.dev>
References: <221888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221888#issuecomment-1475127370
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error from `nix run nixpkgs#nixpkgs-review pr 221888`

```
error: undefined variable 'dateutil'

       at /home/gabriel/.cache/nixpkgs-review/pr-221888/nixpkgs/pkgs/tools/admin/gam/default.nix:27:5:

           26|   propagatedBuildInputs = with python3.pkgs; [
           27|     dateutil
             |     ^
           28|     distro
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --no-allow-import-from-derivation --expr (import /nix/store/0gc4pxnrmxihkfmv4jjmmvqrpmbb42q0-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmp78gaxfza; }) failed to run, /tmp/tmp78gaxfza was stored inspection
```
