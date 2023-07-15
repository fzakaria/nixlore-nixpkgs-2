From: "godalming123" <godalming123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Swift package error
Date: Sat, 15 Jul 2023 16:42:10 +0000
Message-ID: <243681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243681
X-GitHub-Login: godalming123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `swift package` the following error is produced:
```
/nix/store/mvdqpiimfqrv44ihhd4aq104w89qca6i-swift-wrapper-5.8/bin/swift: line 33: exec: swift-package: not found
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nix on fedora after disabling selinux
2. Run `nix-shell -p swift`
3. Withen that shell run `swift package`

### Expected behavior
The swift package command works.

### Notify maintainers
@stephank

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.11-200.fc38.x86_64, Fedora Linux, 38 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243681
