From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: documentation for org-mode is not installed
Date: Wed, 06 Jan 2021 17:48:21 +0000
Message-ID: <108600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108600
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The documentation for org-mode does not appear to be installed. Unsure if this is wanted behavior. I'm comparing with GNU Guix where it is installed.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p emacs --run "emacs -q"`
2. Press `<C-h i m org TAB>`
3. Observe that the manual for Org Mode cannot be found.

**Expected behavior**
The Org Mode manual to be installed, and thus be available offline.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.85, NixOS, 20.09.2390.6b61c1d13a9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"home-manager-20.09, nixos-20.09.2390.6b61c1d13a9, nixos-hardware"`
 - channels(tmplt): `"nixos-20.09.2514.0ad09f96567, unstable-21.03pre261611.a3ab47ec906"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108600
