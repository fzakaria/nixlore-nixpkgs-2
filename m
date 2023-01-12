From: "ilikeavocadoes" <ilikeavocadoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Headphone jack not recognized
Date: Thu, 12 Jan 2023 11:40:24 +0000
Message-ID: <210342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210342
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After update to 22.11, I cannot see my Dell XPS 15 9510's headphone jack as an audio device in PulseAudio anymore. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open PulseAudio Volume Control

### Expected behavior
Should be able to select headphone jack as an output

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.20230110.54644f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.05.342.a634c8f6c1f, nixos-unstable-22.11pre381600.b62ada43050"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210342
