From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PulseAudio doesn't start because of malloc assertion failure after 21.11 update
Date: Wed, 23 Mar 2022 09:14:28 +0000
Message-ID: <165418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165418
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

> Assertion 'size < (1024*1024*96)' failed at pulse/xmalloc.c:72, function pa_xmalloc0(). Aborting.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade to latest 21.11
2. Reboot

### Expected behavior

PulseAudio should start.

### Additional context

[Log](https://gist.github.com/l0b0/dd4151dfe186f8d38649b010e78d3346)

### Notify maintainers

@lovek323

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.106, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336619.01e87b327aa"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165418
