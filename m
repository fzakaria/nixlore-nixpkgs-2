From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rls-1.55 on nixpkgs-unstable fails to build on macOS
Date: Sat, 02 Oct 2021 03:34:34 +0000
Message-ID: <140229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140229
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `nixpkgs.rustPackages.rls` on Darwin, building derivative `/nix/store/pcx9pb2jx3i7ipi2w9vdsl68ngvxnsrn-rls-1.55.0.drv`, compilation fails with:
```
  cargo:warning=curl/lib/hostip.c:73:10: fatal error: 'SystemConfiguration/SCDynamicStoreCopySpecific.h' file not found
  cargo:warning=#include <SystemConfiguration/SCDynamicStoreCopySpecific.h>
  cargo:warning=         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=1 error generated.
  exit status: 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140229
