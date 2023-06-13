From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logseq SIGSEGV
Date: Tue, 13 Jun 2023 20:59:31 +0000
Message-ID: <237629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237629
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Logseq terminates with SIGSEGV as soon as it launches. I

### Steps To Reproduce
Steps to reproduce the behavior:
Launch Logseq using hyperland as wm

### Expected behavior
SHould not crash

### Additional context
Works fine in the prevous generation with nixpkgs updated on 2023-06-12 19:57

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.33-gnu, NixOS, 23.11 (Tapir), 23.11.20230611.75a5ebf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(null): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237629
