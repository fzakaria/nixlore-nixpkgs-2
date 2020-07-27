From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cq-editor aborts when started
Date: Mon, 27 Jul 2020 08:30:11 +0000
Message-ID: <93956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93956
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
the cq-editor application fails to launch and aborts almost immediately.

```
λ nix-shell -p cq-editor

[nix-shell:~]$ CQ-editor
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)

[nix-shell:~]$
```

**To Reproduce**
Steps to reproduce the behavior:
1. Type into the terminal `nix-shell -p cq-editor`
2. Type into the terminal `CQ-editor`.

**Expected behavior**
I expected cq-editor to be started.

**Notify maintainers**
@costrouc  @marcus7070

**Metadata**

```
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 20.09pre228204.467ce5a9f45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre235279.5717d9d2f7c"`
 - channels(rowan.goemans): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93956
