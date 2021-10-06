From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restarting sysinit after rebuild
Date: Wed, 06 Oct 2021 12:25:16 +0000
Message-ID: <140755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140755
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-rebuild test restarting sysinit leading to system shutdown so I can't update.
nixos-rebuild switch leads to broken system (can't boot on stage2).

![135708702-6ead3b0d-3eae-4958-b640-e1b2586e49a5](https://user-images.githubusercontent.com/205880/136201589-71ea93c4-f99d-4910-8588-4ced9eb5e013.jpg)

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.19, NixOS, 21.05.3367.fd8a7fd07da (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3443.ee90403e147, home-manager-20.09, nixos-hardware, nixos-unstable-21.11pre316684.79c444b5bde"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140755
