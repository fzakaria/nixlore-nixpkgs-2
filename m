From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use pipewire/jack with libvirtd
Date: Thu, 09 Dec 2021 14:37:57 +0000
Message-ID: <149862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149862
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Due to #114704 not being merged, and/or pipewire jack libs not overriding the libs in the qemu package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. https://wiki.archlinux.org/title/PCI_passthrough_via_OVMF#Passing_VM_audio_to_host_via_JACK_and_PipeWire

### Additional context
I've tried compiling it myself in nixpkgs, however even though I can get jack working, am unable to get pipewire-jack working with qemu.
The reason I want to do this, is https://wiki.archlinux.org/title/PCI_passthrough_via_OVMF#Passing_VM_audio_to_host_via_JACK_and_PipeWire, which seems to require https://aur.archlinux.org/packages/pipewire-jack-dropin/.
I have not found a way to emulate that behavior with nix, unfortunately.

### Metadata
- system: `"x86_64-linux"`
- host os: `Linux 5.15.4-xanmod1-tt, NixOS, 21.11 (Porcupine)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.16`
- channels(root): `"nixos-21.11.334139.1bd4bbd49be, home-manager-21.11, nixos-unstable-22.05pre335501.c71f061c68b"`
- channels(mado): `"home-manager-21.11, nixos-21.11.334027.e34c5379866, nixos-unstable-22.05pre335501.c71f061c68b"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149862
