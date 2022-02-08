From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-perl and nix-serve fails to build
Date: Tue, 08 Feb 2022 09:43:03 +0000
Message-ID: <158579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158579
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since recenctly, enabling nix-serve breaks rebuilding the system as it's dependency nix-perl fails to build. 
This is the log of the build:
https://gist.github.com/pinpox/b5d5f4b8d20bcbe53a485f5a5752f2b4

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable nix-serve
2. rebuild system


### Expected behavior
System rebuilds fine

### Notify maintainers
@edolstra @InternetUnexplorer @Artturin @Mic92 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - host os: `Linux 5.10.93, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre350399.a529f0c125a"`
 - nixpkgs: `/nix/store/626qldjl59n3cx00l2sd86734vdj99pk-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158579
