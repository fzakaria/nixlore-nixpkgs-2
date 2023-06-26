From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipewire: No sound after connecting to Bluetooth device
Date: Mon, 26 Jun 2023 08:48:04 +0000
Message-ID: <239890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239890
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I can connect to my Bluetooth headset but I get no sound.

### Steps To Reproduce

I'm not sure if you will face the same issue, but here are the steps:

1. Connect Bluetooth headset.
2. Try playing a video.

### Expected behavior

I should get sound.

### Additional context

This issue is not present if I pin `nixpkgs` to `6f95dd4fd050daf017cae2dfeb1cea1ec0e4c1a1`. However, I couldn't find the exact commit where the issue was introduced.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.11 (Tapir), 23.11.20230625.07059ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/store/hmdjvalbmsb9x9wir7xq8y623abjl55w-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239890
