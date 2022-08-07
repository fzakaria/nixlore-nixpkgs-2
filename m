From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opentrack-user-interface.so: invalid ELF header
Date: Sun, 07 Aug 2022 08:35:47 +0000
Message-ID: <185520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185520
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`opentrack` crashes with
```
/nix/store/khm7x0lhf4j8mc43q4lycv1ylb532xfj-opentrack-2.3.13/bin/opentrack: error while loading shared libraries: /nix/store/khm7x0lhf4j8mc43q4lycv1ylb532xfj-opentrack-2.3.13/libexec/opentrack/opentrack-user-interface.so: invalid ELF header
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#opentrack`

### Expected behavior
No crash

### Additional context
It appears that `opentrack-user-interface.so` is wrapped by a Qt hook.

Also affected on 22.05.

Reported on [Reddit](https://www.reddit.com/r/NixOS/comments/wi2qs6/invalid_elf_header/)

### Notify maintainers
@zaninime 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.20220806.72f492e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/nix/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185520
