From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: I cant use llpp to view a pdf.
Date: Sat, 05 Feb 2022 03:39:09 +0000
Message-ID: <158197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158197
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
llpp Pro\ Java\ 7\ NIO.2.pdf 
Fatal error: exception Failure("X connection failed maj=11 min=0 reason=\"No protocol specified\\n\"")

### Steps To Reproduce
Steps to reproduce the behavior:
1. install llpp
2. llpp xxx.pdf in terminal


### Additional context
no

### Notify maintainers
@pSub 

### Metadata

[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.94, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-21.11.335665.0f316e4d72d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158197
