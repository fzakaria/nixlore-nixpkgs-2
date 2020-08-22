From: "hloeffler" <hloeffler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-channel --help not working
Date: Sat, 22 Aug 2020 20:57:06 +0000
Message-ID: <96032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96032
X-GitHub-Login: hloeffler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nix-channel --help
shows
`sh: nroff: command not found`

**To Reproduce**
Steps to reproduce the behavior:
1. nix-channel --help

**Expected behavior**
output

**Additional context**
nix-channel --help =>` sh: nroff: command not found`

man man =>`man: no manual entry for 'man'`

nixos-option documentation.man.enable => `Value:true`

this is working:

nix run nixpkgs.groff -c nix-channel --help

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.58, NixOS, 20.03.2835.ebf59916232 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2835.ebf59916232, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96032
