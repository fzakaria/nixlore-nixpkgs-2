From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: moonlight-qt
Date: Sat, 29 Apr 2023 01:32:12 +0000
Message-ID: <228828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228828
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `moonlight-qt`

### Build log
https://hydra.nixos.org/build/217464408/nixlog/1
(also experiencing this locally)

### Additional context

Likely caused by [one of these commits](https://hydra.nixos.org/api/scmdiff?branch=&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev1=92d5bc4563c80647228696d6cf5d6d11b7a430a7&rev2=d12fa94d29856187b1c80db4edf4588df986d217&type=git).

### Notify maintainers

@luc65r 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0, NixOS, 23.05 (Stoat), 23.05.20230426.d6b863f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/wsci3as2flp84w6w5gzbyphxzf6ilasd-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228828
