From: "overtoneblue" <overtoneblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cider: 1.6.0->1.6.1 version bump causes error on launch-fails to start application
Date: Mon, 22 May 2023 00:16:19 +0000
Message-ID: <233327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233327
X-GitHub-Login: overtoneblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cider application fails to start providing this error: 
`/nix/store/75ylj23za2hpr8shms7i28ma58qxvjbc-cider-1.6.1-init: line 19: /home/selmer/download/appimage-exec.sh -w /nix/store/bya3wm74vxxxp3bcbp0wpawx9icymcsz-cider-1.6.1-extracted --: No such file or directory`

This error was not present on my system when using cider 1.6.0, moving to 1.6.1 causes this issue for me.

### Steps To Reproduce
Steps to reproduce the behavior:
Install Cider package 1.6.1 using nixpkgs unstable

### Expected behavior
App should start and launch normally

### Notify maintainers
@cigrainger 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.3.3, NixOS, 23.05 (Stoat), 23.05.20230520.3005f20`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.15.0`
- nixpkgs: `/nix/store/ivbddh1g0p4rc85lksflqp2clcpfqfp3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233327
