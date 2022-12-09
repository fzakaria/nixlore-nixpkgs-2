From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openscad fails to build
Date: Fri, 09 Dec 2022 20:02:01 +0000
Message-ID: <205363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205363
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
```
% cd $(mktemp -d)

% nix build 'github:nixos/nixpkgs/9e4a15be2c56ef710392d3464ce68b298fcafe84#openscad'                                                                                                                                                         
error: builder for '/nix/store/wvj3pc1n79zyq9y19sy2v98bkvbpzy7n-openscad-2021.01.drv' failed with exit code 2;
       last 10 log lines:
       >       |
       > make: *** [Makefile:3457: objects/src/GeometryEvaluator.o] Error 1
       > make: *** [Makefile:3904: objects/src/export_stl.o] Error 1
       > make: *** [Makefile:4032: objects/src/export_off.o] Error 1
       > make: *** [Makefile:3946: objects/src/export_amf.o] Error 1
       > make: *** [Makefile:4243: objects/src/import.o] Error 1
       > make: *** [Makefile:4145: objects/src/export_nef.o] Error 1
       > make: *** [Makefile:4366: objects/src/import_amf.o] Error 1
       > make: *** [Makefile:4310: objects/src/import_off.o] Error 1
       > make: *** [Makefile:4200: objects/src/export_png.o] Error 1
       For full logs, run 'nix log /nix/store/wvj3pc1n79zyq9y19sy2v98bkvbpzy7n-openscad-2021.01.drv'.

% nix log /nix/store/wvj3pc1n79zyq9y19sy2v98bkvbpzy7n-openscad-2021.01.drv
```
### Build log

https://gist.github.com/anna328p/4f87c495890d55c65b4c931105f6f8e4

### Additional context

https://github.com/NixOS/nixpkgs/pull/201678
https://github.com/NixOS/nixpkgs/issues/205215

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205363
