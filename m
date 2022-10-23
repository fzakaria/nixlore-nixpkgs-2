From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-tools fails to build on master
Date: Sun, 23 Oct 2022 20:50:46 +0000
Message-ID: <197430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197430
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/yr7jx349mshyjr9ca10w84v60z3wfxvc-android-tools-31.0.3p1.drv' failed with exit code 2;
       last 10 log lines:
       > [ 52%] Linking CXX static library liblibjsonpbparse.a
       > [ 52%] Built target libjsonpbparse
       > make[1]: *** [CMakeFiles/Makefile2:439: vendor/CMakeFiles/libadb.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 52%] Linking CXX executable mke2fs.android
       > [ 52%] Built target mke2fs.android
       > [ 52%] Linking CXX static library liblibandroidfw.a
       > [ 52%] Built target libandroidfw
       > [ 52%] Built target fipsmodule
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/yr7jx349mshyjr9ca10w84v60z3wfxvc-android-tools-31.0.3p1.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197430
