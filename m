From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libva1-minimal on unstable
Date: Fri, 10 Feb 2023 09:45:23 +0000
Message-ID: <215664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215664
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
`nixos-rebuild switch` on latest unstable.

### Build log

https://gist.githubusercontent.com/YellowOnion/38dda10a7b50cad2464a5a48dd5884f9/raw/9b98cda53a4164777b7800ebab71530685ef055d/gistfile1.txt

### Notify maintainers

@SuperSandro2000

### Metadata
``` nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-02440-gb8060a52c0aa, NixOS, 23.05 (Stoat), 23.05pre438971.8ba56d7c0d7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(daniel): `"home-manager"`
 - channels(root): `"nixos, nixos-unstable, nixpkgs-master"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215664
