From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: photoflow: fails to build:
Date: Wed, 29 Sep 2021 20:55:36 +0000
Message-ID: <139963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139963
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered `photoflow` build failure when tested reverse dependencies of unrelated change. Hydra also sees the failure since May: https://hydra.nixos.org/build/154595755
```
/build/source/src/operations/denoise.cc:30:10: fatal error: vips/cimg_funcs.h: No such file or directory
   30 | #include <vips/cimg_funcs.h>
      |          ^~~~~~~~~~~~~~~~~~~
```
cc @MtP76

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: photoflow
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139963
