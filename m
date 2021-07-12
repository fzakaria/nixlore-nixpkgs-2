From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syslinux fails to build when disabling cache
Date: Mon, 12 Jul 2021 17:51:59 +0000
Message-ID: <130033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130033
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
-bash-4.2$ nix build --offline --refresh .#syslinux
error: hash mismatch in fixed-output derivation '/nix/store/0g9v92jblwv9819z846nf7rsj5yk5xsc-0005-gnu-efi-version-compatibility.patch.drv':
         specified: sha256-hhCVnfbAFWj/R4yh60qsMB87ofW9RznarsByhl6L4tc=
            got:    sha256-+aF5qCRpRRBR227a5tv0/CK98mwX1uRgTgOTMnEcMiY=
error: 1 dependencies of derivation '/nix/store/7vnfbq4czwvcigfym5l0axbwxvf1pf24-syslinux-unstable-20190207.drv' failed to build
```

**Expected behavior**
syslinux should build

**Notify maintainers**
@samueldr 

cc @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130033
