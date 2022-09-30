From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davinci-resolve: error while loading shared libraries: libc++.so.1
Date: Fri, 30 Sep 2022 17:59:22 +0000
Message-ID: <193750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193750
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since the last update, it does not start anymore.

```
[davidak@gaming:~]$ davinci-resolve 
/nix/store/zdzpakjhppr6hd47y3ardxnl9hyfm45s-davinci-resolve-17.4.3/bin/resolve: error while loading shared libraries: libc++.so.1: cannot open shared object file: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install davinci-resolve
2. Run davinci-resolve

### Expected behavior
Working Program.

### Additional context

**Workaround**: Use the package from unstable channel.

### Notify maintainers
@jshcmpbll

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.05 (Quokka), 22.05.3284.b542cc75fa0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193750
