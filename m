From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davinci-resolve: error while loading shared libraries: libcrypt.so.1
Date: Wed, 26 Oct 2022 02:52:48 +0000
Message-ID: <197821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197821
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

it does not start anymore

```
[davidak@gaming:~]$ davinci-resolve 
/nix/store/aww22wz1z6mzy46dd27q2620sjhh52wn-davinci-resolve-17.4.3/bin/resolve: error while loading shared libraries: libcrypt.so.1: cannot open shared object file: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install davinci-resolve
2. Run davinci-resolve

### Expected behavior
Working Program.

### Additional context

### Notify maintainers
@jshcmpbll

### Metadata

Installed from unstable 22.11pre420742.f994293d1eb.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.3, NixOS, 22.05 (Quokka), 22.05.3767.6107f97012a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197821
