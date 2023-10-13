From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llpp
Date: Fri, 13 Oct 2023 13:21:36 +0000
Message-ID: <260888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260888
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *llpp*

### Build log
https://0x0.st/H4J6.txt

### Additional context

Works on 22.05

22.05 probably depends on insecure `mupdf` with:
```
       Known issues:
        - CVE-2020-26519: denial of service when parsing JBIG2
        - CVE-2017-5991: NULL pointer dereference
```

### Notify maintainers

@pSub 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.20231008.2646b29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(ces): `"nixos-unstable, unstable"`
 - nixpkgs: `/nix/store/f01vs5kvjjxd870d55nqp0qxk251xjqv-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260888
