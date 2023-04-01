From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: megasync
Date: Sat, 01 Apr 2023 06:53:13 +0000
Message-ID: <224176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224176
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *megasync*

### Build log

```
mega/src/gfx/freeimage.cpp:316:44: error: invalid conversion from 'const AVCodec*' to 'AVCodec*' [-fpermissive]
  316 |     AVCodec* decoder = avcodec_find_decoder(codecId);
      |                        ~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
      |                                            |
      |                                            const AVCodec*
```

### Additional context

f4af3b77fd86f33239fe5770f9eaba3ecef0de11 builds fine

### Notify maintainers

@michojel

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7-zen1, NixOS, 23.05 (Stoat), 23.05.20230330.e3652e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixos-22.11-small-22.11-small"`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224176
