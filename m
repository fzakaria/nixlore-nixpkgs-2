From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnustep.base fails with undeclared identifier
Date: Wed, 03 Mar 2021 13:37:26 +0000
Message-ID: <114982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114982
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On current nixos-unstable.273435.0aeba64fb26

```
GSICUString.m:71:18: error: use of undeclared identifier 'TRUE'
          return TRUE;
                 ^
GSICUString.m:80:18: error: use of undeclared identifier 'FALSE'
          return FALSE;
                 ^
GSICUString.m:104:18: error: use of undeclared identifier 'TRUE'
          return TRUE;
                 ^
GSICUString.m:113:18: error: use of undeclared identifier 'FALSE'
          return FALSE;
                 ^
GSICUString.m:135:10: error: use of undeclared identifier 'TRUE'
  return TRUE;
         ^
GSICUString.m:170:66: error: use of undeclared identifier 'TRUE'
  UTextNSStringAccess(ut, r.location + [replacement length] + 1, TRUE);
                                                                 ^
6 errors generated.
make[4]: *** [/nix/store/30lplyafa61czlk6slm1vr1002v891zb-gnustep-make-2.8.0/share/GNUstep/Makefiles/rules.make:515: obj/libgnustep-base.obj/GSICUString.m.o] Error 1
make[3]: *** [/nix/store/30lplyafa61czlk6slm1vr1002v891zb-gnustep-make-2.8.0/share/GNUstep/Makefiles/Instance/library.make:278: internal-library-all_] Error 2
make[2]: *** [/nix/store/30lplyafa61czlk6slm1vr1002v891zb-gnustep-make-2.8.0/share/GNUstep/Makefiles/Master/rules.make:297: libgnustep-base.all.library.variables] Error 2
make[1]: *** [/nix/store/30lplyafa61czlk6slm1vr1002v891zb-gnustep-make-2.8.0/share/GNUstep/Makefiles/Master/library.make:37: internal-all] Error 2
make: *** [/nix/store/30lplyafa61czlk6slm1vr1002v891zb-gnustep-make-2.8.0/share/GNUstep/Makefiles/Master/serial-subdirectories.make:53: internal-all] Error 2
builder for '/nix/store/s49agcc7rna1ady88i92v09wdnkiszhf-gnustep-base-1.27.0.drv' failed with exit code 2
cannot build derivation '/nix/store/yrzb3sfdr9nxcn33vp7y9z5jpm9ja5pg-unar-1.10.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l3wzhx2235jrvayzi8zn94x2bxd0nx67-bookworm-1.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dy8n0vw4yv1k3src9v5s36kfwww2gy1l-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7vb2p3cawrwplvpg2z9lmyhwrddpj0i5-nixos-system-janlap-21.05pre273435.0aeba64fb26.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7vb2p3cawrwplvpg2z9lmyhwrddpj0i5-nixos-system-janlap-21.05pre273435.0aeba64fb26.drv' failed
```

[inst.log](https://github.com/NixOS/nixpkgs/files/6076288/inst.log), similar to https://github.com/NixOS/nixpkgs/issues/76927

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114982
