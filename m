From: "mcdviii" <mcdviii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'Unit fprintd.service could not be found
Date: Sun, 14 Mar 2021 08:27:25 +0000
Message-ID: <116291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116291
X-GitHub-Login: mcdviii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`sudo systemctl status/start fprintd` returns `Unit fprintd.service could not be found.`


### Steps to reproduce
Add user to `input` group via `extraGroups` & install `fprintd`, `libfprint` & `imagemagick` using `environment.systemPackeges`


## Technical details

`nix-shell -p nix-info --run "nix-info -m"`:

- system: `"x86_64-linux"`
- host os: `Linux 5.4.89, NixOS, 20.09.2642.88f00e7e12d (Nightingale)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.10`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116291
