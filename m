From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop (electron) audio not working with PipeWire
Date: Sun, 21 Nov 2021 16:17:38 +0000
Message-ID: <146887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146887
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using Signal-Desktop on Wayland together with Pipewire. Listening to voice messages doesn't seem to work, there's no audio output.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Signal-Desktop
2. Click play on voice message

### Expected behavior
Voice message should be played back

### Notify maintainers
@ixmatus @primeos @equirosa

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.05.4132.24528474d2b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4132.24528474d2b, unstable-21.11pre331460.931ab058daa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146887
