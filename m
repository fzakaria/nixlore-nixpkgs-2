From: "pniedzwiedzinski" <pniedzwiedzinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pinentry-gnome3 does not run as gui app
Date: Fri, 25 Sep 2020 14:06:08 +0000
Message-ID: <98759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98759
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Pinentry launches in the terminal, instead of GUI window. I'm using dwm. Here's part of `configuration.nix`:
```nix
programs.gnupg = {
    agent = {
      enable = true;
      enableSSHSupport = true;
      pinentryFlavor = "gnome3";
    };
  };
```
**To Reproduce**
Steps to reproduce the behavior:
1. Use this config
2. `gpg --sign` some file

**Expected behavior**
I'm using gpg in some background scripts so I would like to be prompted about the passphrase.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.03.2913.4bd1938e03e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(pn): `"home-manager-20.03, nixos-21.03pre244045.1179840f9a8, nixpkgs-21.03pre244045.1179840f9a8, unstable"`
 - channels(root): `"nixos-20.03.2913.4bd1938e03e"`
 - nixpkgs: `/home/pn/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - gnupg
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98759
