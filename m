From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-bin requires gtk2
Date: Mon, 07 Mar 2022 05:03:09 +0000
Message-ID: <163101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163101
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
firefox-bin package requires gtk2 despite firefox doesn't use gtk2 for a long time

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install any of packages from the firefox-bin family

### Expected behavior
firefox-bin doesn't install gtk2 as dependency

### Additional context
https://bugzilla.mozilla.org/show_bug.cgi?id=1377445#c32

### Notify maintainers
@taku0 @lovesegfault 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.3-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos-22.05pre338578.a2e281f5770"`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163101
