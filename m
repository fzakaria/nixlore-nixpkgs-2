From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gzdoom (4.7.1) doesn't run due to kdialog error
Date: Thu, 13 Jan 2022 18:17:22 +0000
Message-ID: <154918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154918
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

running gzdoom results in `sh: kdialog: command not found` and quits.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p gzdoom
2. gzdoom

### Expected behavior
I enter hell and banish demons.

### Additional context
https://github.com/flathub/org.zdoom.GZDoom/issues/10

mentioned here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.20220103.88579ef (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(user): `"nixgl, stable-21.05.4709.88579effa7e"`
 - channels(root): `"nixos-21.11pre332093.7fad01d9d5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154918
