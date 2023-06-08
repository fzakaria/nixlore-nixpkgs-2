From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [git] fatal: fsmonitor--daemon not supported on this platform
Date: Thu, 08 Jun 2023 02:14:36 +0000
Message-ID: <236562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236562
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
❯ nix-shell -p gitFull
❯ git fsmonitor--daemon 
fatal: fsmonitor--daemon not supported on this platform
❯ uname -a
Linux ghuntley-net 6.2.14 #1-NixOS SMP PREEMPT_DYNAMIC Sun Apr 30 23:29:23 UTC 2023 x86_64 GNU/Linux
```

### Additional context

https://git-scm.com/docs/git-fsmonitor--daemon

### Notify maintainers

cc @figsoda

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.14, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11, unstable"`
 - nixpkgs: `/nix/store/8qsskshj1ar1kwshl8hda5ay8862cdx2-nixpkgs-src`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236562
