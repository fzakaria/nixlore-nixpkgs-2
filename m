From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulseaudio interface to pipewire does not work
Date: Thu, 18 Aug 2022 05:39:55 +0000
Message-ID: <187226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187226
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Pavucontrols hangs at `Establishing connection to Pulseaudio`, KDE sees no audio devices, and firefix can't play audio. But qjackctl works, and pianoteq succesfully outputs audio via JACK interface.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable pipewire with `pulse.enable = true;` and `jack.enable = true;`

Strangely, I can't reproduce this on my desktop, but have this issue on my laptop.

### Expected behavior
Pulseaudio interface to Pipewire should work. It used to work before some update.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11pre400958.762b0033295`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(suhr): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187226
