From: "robaca" <robaca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipewire 0.3.42 causing issues with Jabra Headset Microphone
Date: Tue, 22 Mar 2022 17:19:05 +0000
Message-ID: <165300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165300
X-GitHub-Login: robaca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since update to pipewire 0.3.42 in 21.11, I cannot use my Jabra headset microphone any more. It seems like a known issue fixed in 0.3.43 (https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/1975). 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Activate pipewire on NixOS 0.3.42
2. Connect a Jabra Evolve2 75 headset via Dongle
3. In PulseAudio Mixer, the microphone does not show a sound meter and does not work.

### Expected behavior
Jabra Microphone works like before

### Screenshots
![image](https://user-images.githubusercontent.com/580474/159537906-4cf3c8aa-e6f7-47cd-933a-55f8198ad141.png)

### Notify maintainers
@jtojnar @kranzes

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.15, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"home-manager, nixos-21.11pre333218.263ef4cc414, nixos-1909-19.09.2522.75f4ba05c63, unstable-21.11pre333180.98747f27ecf"`
 - channels(carsten): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165300
