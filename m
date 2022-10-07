From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qView often segfaults
Date: Fri, 07 Oct 2022 17:57:16 +0000
Message-ID: <194953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194953
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As the title implies, qView segfaults bery often when opening files. Unfortunately, I haven't found the exact conditions for reproducing this.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a file with qView
2. Watch it crash sometimes

### Expected behavior
qView doesn't segfault.

### Additional context
What other info can I give in this scenario to help with debugging? Strace output? It's very long...

### Notify maintainers
@acowley

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.11-zen1, NixOS, 22.11 (Raccoon), 22.11pre414488.b7a6fde153d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(foxtrot): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194953
