From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libjfxwebkit.so missing in jdk in unstable channel
Date: Sun, 27 Feb 2022 10:48:42 +0000
Message-ID: <162064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162064
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There is libjfxwebkit.so in openjdk 17 in 21.11 (on my system the path is `/nix/store/liziz11l6wjw4vrl45ad2255ak0n2cd8-openjdk-17.0.1+12/lib/openjdk/lib/`) while it is missed in unstable (on my system the path is `/nix/store/yirggs7jnyxbhdmk342f6an4ifkgmbgv-openjdk-17.0.1+12/lib/openjdk/lib/`).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install jdk from unstable

### Notify maintainers

@edwtjo @asbachb @bachp

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98-hardened1, NixOS, 21.11 (Porcupine)`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162064
