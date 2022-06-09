From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syntax error, unexpected '=', expecting ')' in system.replaceRuntimeDependencies
Date: Thu, 09 Jun 2022 22:31:44 +0000
Message-ID: <177103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177103
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
       at /nix/store/d3kmcclwdvpl7ag54rqj16haiqb5gnky-references.nix:508:101:

          507|   "/nix/store/1bmw5jqqhr4m1v3m400vd49szyqlng8z-libimobiledevice-1.3.0+date=2022-05-22" = [
          508|     (builtins.storePath /nix/store/99piydkdj8jf5qjp7rsbdxjbmmgcrq6h-libimobiledevice-glue-0.pre+date=2022-05-22)
             |                                                                                                     ^
          509|     (builtins.storePath /nix/store/bbkyz80ngh3ckp38njiq5jwamqppfjch-libusbmuxd-2.0.2+date=2022-05-04)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Here's my config: https://github.com/ilya-fedin/nixos-configuration
    I got the error while upgrading to nixpkgs e0169d7a9d324afebf5679551407756c77af8930

### Expected behavior
A successful system rebuild

### Notify maintainers
@shlevy

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5-zen1, NixOS, 22.05 (Quokka), 22.05.20220503.cbe587c`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.0pre20220428_4bb111c`
 - nixpkgs: `/etc/static/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177103
