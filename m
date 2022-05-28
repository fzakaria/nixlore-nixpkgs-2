From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gbl.aarch64-darwin:
Date: Sat, 28 May 2022 08:58:40 +0000
Message-ID: <175087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175087
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

https://hydra.nixos.org/build/174775275/nixlog/1


### Build log

```
error: failed to run custom build command for `ring v0.14.6`
(...)
  --- stderr
  /private/tmp/nix-build-gbl-0.3.1.drv-0/gbl-0.3.1-vendor.tar.gz/ring/pregenerated/aesv8-armx-linux64.S:17:17: error: unexpected token in '.section' directive
  .section .rodata
                  ^
```

### Additional context

Issue in upstream 'ring' dependency, already fixed on ring 0.16.6 (https://github.com/briansmith/ring/issues/1063)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175087
