From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjfx17: missing libjfxwebkit.so
Date: Wed, 27 Jul 2022 21:57:38 +0000
Message-ID: <183157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183157
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On openJFX17, the libjfxwebkit.so file is missing. it is present on openjfx11 and openjfx15

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install openjfx17
2. Try to use a java app that uses said library
3. The java app fails to use the nonexistent library

### Expected behavior
The library should be there.

### Screenshots
![image](https://user-images.githubusercontent.com/78878262/181379546-75409c37-6a81-483b-809c-b9361d485cc3.png)

### Notify maintainers
@abbradar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13-zen1, NixOS, 22.11 (Raccoon), 22.11pre393800.e494a908e88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183157
