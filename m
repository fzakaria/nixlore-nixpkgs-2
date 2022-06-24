From: "wh0" <wh0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: publicsuffix-list /build/file: No such file or directory
Date: Fri, 24 Jun 2022 04:03:08 +0000
Message-ID: <178825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178825
X-GitHub-Login: wh0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build publicsuffix-list

### Build log
```
checking outputs of '/nix/store/axmrgrxmm6sqkapbn2yn38wyynbn0s54-publicsuffix-list-2021-09-03.drv'...

trying https://github.com/publicsuffix/list/archive/2533d032871e1ef1f410fc0754b848d4587c8021.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  104k    0  104k    0     0   297k      0 --:--:-- --:--:-- --:--:--  297k
unpacking source archive /build/2533d032871e1ef1f410fc0754b848d4587c8021.tar.gz
tar: /build/file: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
error: builder for '/nix/store/axmrgrxmm6sqkapbn2yn38wyynbn0s54-publicsuffix-list-2021-09-03.drv' failed with exit code 2
```
### Additional context
the error message is similar to the one in #176286, so it's probably related to the fetchzip changes in #173430

### Notify maintainers

@c0bw3b @Artturin , if I may

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.109+, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(...): `"nixpkgs"`
 - nixpkgs: `/home/.../.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178825
