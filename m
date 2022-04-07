From: "khrj" <khrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yaru-theme fails to build
Date: Thu, 07 Apr 2022 11:03:14 +0000
Message-ID: <167685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167685
X-GitHub-Login: khrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
yaru-theme fails to build on the latest nixos-unstable

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix shell nixpkgs/nixos-unstable#yaru-theme`
2. Build fails

### Expected behavior
Buiild succeeds

### Screenshots

[asciinema](https://asciinema.org/a/H4NCYWD05gpPmdVzzj6RVewDv)

![image](https://user-images.githubusercontent.com/44947946/162182524-2592cc18-67c9-467c-9075-05846b5b4c6f.png)


### Notify maintainers
@fortuneteller2k @maxeaubrey

### Metadata

```console
~
❯ nix shell nixpkgs#nix-info

[khushraj@khushrajs-desktop:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05.20220406.b6966d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - channels(root): `""`
 - channels(khushraj): `""`
 - nixpkgs: `/nix/store/dpj59pj2msmd25q4mdmbvpmaa2j814rm-source````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167685
