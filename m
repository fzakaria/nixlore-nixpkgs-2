From: "andre-krueger" <andre-krueger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neo layout - 4th layer arrow keys not working in JetBrains IDEs
Date: Thu, 25 Feb 2021 00:23:21 +0000
Message-ID: <114299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114299
X-GitHub-Login: andre-krueger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The 4th layer arrow keys for the Neo keyboard layout don't work in all JetBrains IDEs (Android Studio works, though).
I tested also on the stable channel before switching to nixos-unstable, and there the arrow keys from the 4th layer worked fine, even without enabling `Use national layouts for shortcuts` from the Settings (Keymap), how it is explained here: https://youtrack.jetbrains.com/issue/IDEA-256569.
Enabling `Use national layouts for shortcuts` on the nixos-unstable builds of the IDEs unfortunately doesn't solve the problem, only applying this patch does: https://github.com/chenkelmann/neo2-awt-hack

**To Reproduce**
Steps to reproduce the behavior:
1. Choose the Neo 2 layout
2. Install a JetBrains IDE like CLion and open a text file
3. The arrow keys, which can be accessed on the 4th layer, don't work

**Expected behavior**
The arrow keys in the 4th layer should work in all JetBrains IDEs like they did in the nixos-20.09 channel, without having to apply the neo2-awt-hack and without enabling `Use national layouts for shortcuts`.

**Additional context**
Information about the layout (e.g. how to access the 4th layer arrow keys): https://neo-layout.org/

**Notify maintainers**

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 21.05pre271938.c7d0dbe094c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre271938.c7d0dbe094c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114299
