From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calligra fails to build
Date: Mon, 09 May 2022 07:10:53 +0000
Message-ID: <172139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172139
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
error: builder for '/nix/store/6zz5p3x7gpc3gd689nfh0q8ggg25g5qm-calligra-3.2.1.drv' failed with exit code 2;
       last 10 log lines:
       > [ 67%] Building CXX object sheets/CMakeFiles/calligrasheetsodf.dir/SheetPrint_p.cpp.o
       > [ 67%] Building CXX object sheets/CMakeFiles/calligrasheetsodf.dir/odf/SheetsOdfValidity.cpp.o
       > [ 67%] Building CXX object sheets/CMakeFiles/calligrasheetsodf.dir/odf/SheetsOdfRegion.cpp.o
       > [ 67%] Building CXX object sheets/CMakeFiles/calligrasheetsodf.dir/odf/SheetsOdfCell.cpp.o
       > [ 67%] Building CXX object sheets/CMakeFiles/calligrasheetsodf.dir/Value.cpp.o
       > [ 67%] Building CXX object sheets/CMakeFiles/calligrasheetsodf.dir/ValidityStorage.cpp.o
       > [ 67%] Building CXX object sheets/CMakeFiles/calligrasheetsodf.dir/Validity.cpp.o
       > [ 67%] Linking CXX shared library libcalligrasheetsodf.so
       > [ 67%] Built target calligrasheetsodf
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/6zz5p3x7gpc3gd689nfh0q8ggg25g5qm-calligra-3.2.1.drv'.
```

https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-jobs

![Screenshot from 2022-05-09 09-09-34](https://user-images.githubusercontent.com/91113/167358331-c7d7989c-7d84-46fb-9bb4-548cbac82216.png)


### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
no fail

### Additional context


### Notify maintainers
@ebzzry @zraexy

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre375061.c777cdf5c56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"home-manager-21.11.tar.gz, nixos, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172139
