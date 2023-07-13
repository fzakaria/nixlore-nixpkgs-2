From: "Tofixrs" <Tofixrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cant mount a ntfs drive in thunar with boot.supportedFileSystems = ["nfts"]; enabled
Date: Thu, 13 Jul 2023 09:25:50 +0000
Message-ID: <243234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243234
X-GitHub-Login: Tofixrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cant mount a ntfs drive in thunar with boot.supportedFileSystems = ["nfts"]; enabled

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11pre503276.f2406198ea0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(tofix): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243234
