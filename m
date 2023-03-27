From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: knot-resolver and others: error: cqueues not supported for interpreter lua
Date: Mon, 27 Mar 2023 20:11:21 +0000
Message-ID: <223437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223437
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A knot-resolver`

### Build log

```
❯ nix-build -A knot-resolver
error: cqueues not supported for interpreter lua

```

### Additional context

Bisecting pointed to https://github.com/NixOS/nixpkgs/pull/219846

### Notify maintainers

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223437
