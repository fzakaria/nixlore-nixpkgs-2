From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redis-7.0.4 build failure
Date: Tue, 19 Jul 2022 12:07:21 +0000
Message-ID: <182088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182088
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build redis on master

### Build log
[build.log](https://github.com/NixOS/nixpkgs/files/9140853/build.log)

### Additional context
Discovered by building the nextcloud NixOS test in #182067

### Notify maintainers

@berdario @globin @marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.10, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182088
