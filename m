From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zrythm: crashes on startup
Date: Tue, 02 Aug 2022 14:38:45 +0000
Message-ID: <184839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184839
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

ZRYTHM crashes on launch with
```
--- SIGTRAP {si_signo=SIGTRAP, si_code=SI_KERNEL} ---                                                                                                                                         
+++ killed by SIGTRAP (core dumped) +++                                                                                                                                                       
```
### Steps To Reproduce

A) `nix run nixpkgs#zrythm`
B) `nix run nixpkgs/nixos-22.05#zrythm`

### Expected behavior

The application starts.

### Notify maintainers

@tshaynik
@magnetophon

### Metadata
```
-> % NIX_PATH=$(pwd) nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/9m5k22zdy4s1yh003ma0igqmmrvncww1-bash-interactive-5.1-p16-dev
copying path '/nix/store/9m5k22zdy4s1yh003ma0igqmmrvncww1-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.20220722.e3583ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `""`
 - channels(steffen): `"home-manager-21.05"`
 - nixpkgs: `/home/steffen/code/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184839
