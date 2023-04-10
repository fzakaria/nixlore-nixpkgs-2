From: "kd2hbv" <kd2hbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to run chirpw package
Date: Mon, 10 Apr 2023 15:17:53 +0000
Message-ID: <225587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225587
X-GitHub-Login: kd2hbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

chirpw refuses to open (nixos 2211, running xfce desktop environment).  When run from the terminal, I get the following:

Traceback (most recent call last):
  File "/nix/store/p54yifssjbf06i04cbbnhfjii1116cl2-chirp-daily-20220823/bin/.chirpw-wrapped", line 106, in <module>
    vmaj, vmin = pyver.split(".", 2)
ValueError: too many values to unpack

### Steps to reproduce

Add chirp to the user packages.
rebuild nixos.
reboot

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

this path will be fetched (0.01 MiB download, 0.04 MiB unpacked):
  /nix/store/vy1gljyx0hx57bjnsyj05g3xw1bm2v6m-stdenv-linux
copying path '/nix/store/vy1gljyx0hx57bjnsyj05g3xw1bm2v6m-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.104, NixOS, 22.11 (Raccoon), 22.11.3408.a575c243c23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225587
