From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fzf fatal error mallocgc called without a P or outside bootstrapping
Date: Sun, 02 Oct 2022 10:28:38 +0000
Message-ID: <194047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194047
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When invoked, `fzf` is crashing

```
$ fzf
fatal error: mallocgc called without a P or outside bootstrapping
runtime: panic before malloc heap initialized
```

### Steps To Reproduce

1. run `fzf` from nixpkgs-unstable 10ecda252ce1b3b1d6403caeadbcc8f30d5ab796
2. get an error

### Expected behavior

It should work


### Notify maintainers

@Br1ght0ne @Ma27 @zowoq 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.1-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220930.10ecda2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/dnmxp9a0mq2affmwq01nr2774y4mkkx1-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194047
