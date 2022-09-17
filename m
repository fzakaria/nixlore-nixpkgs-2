From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [package] github-desktop
Date: Sat, 17 Sep 2022 16:25:25 +0000
Message-ID: <191681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191681
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build githhub-desktop

### Build log
```
error: builder for '/nix/store/bnpc2j02df0c60jbkn7pvv2mj3azzcvy-github-desktop-3.0.5.drv' failed with exit code 1;
       last 10 log lines:
       > setting RPATH to: /nix/store/hhwkvh589y34p6znr2rcv28zw9afjccj-systemd-251.4/lib:/nix/store/jyiybh44fcvypizjnl3yrffqr8mndhid-zlib-1.2.12/lib
       > setting interpreter of /nix/store/1ihqz1na2h70l7jhlilz1zis6s7d3w6w-github-desktop-3.0.5/opt/resources/app/git/bin/git
       > searching for dependencies of /nix/store/1ihqz1na2h70l7jhlilz1zis6s7d3w6w-github-desktop-3.0.5/opt/resources/app/git/bin/git
       >     libz.so.1 -> found: /nix/store/jyiybh44fcvypizjnl3yrffqr8mndhid-zlib-1.2.12/lib
       > setting RPATH to: /nix/store/hhwkvh589y34p6znr2rcv28zw9afjccj-systemd-251.4/lib:/nix/store/jyiybh44fcvypizjnl3yrffqr8mndhid-zlib-1.2.12/lib
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libssl.so.1.1 wanted by /nix/store/1ihqz1na2h70l7jhlilz1zis6s7d3w6w-github-desktop-3.0.5/opt/resources/app/git/libexec/git-core/git-imap-send
       > error: auto-patchelf could not satisfy dependency libcrypto.so.1.1 wanted by /nix/store/1ihqz1na2h70l7jhlilz1zis6s7d3w6w-github-desktop-3.0.5/opt/resources/app/git/libexec/git-core/git-imap-send
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix log /nix/store/bnpc2j02df0c60jbkn7pvv2mj3azzcvy-github-desktop-3.0.5.drv'.
```

### Additional context
Libs not added to the Update of Package:

### Notify maintainers
@kilianar @risicle @r-ryantm 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.11 (Raccoon), 22.11pre408963.823e2c9b0a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(dennis): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191681
