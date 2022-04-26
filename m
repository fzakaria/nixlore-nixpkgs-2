From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] mono4: fix build for Darwin platform
Date: Tue, 26 Apr 2022 10:35:28 +0000
Message-ID: <170406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170406
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
the build was broken with the commit 4f5830cf9e2bc9eaae38a9adf9e515ecaa4b29cb
ref: https://github.com/NixOS/nixpkgs/pull/66528
```
error: builder for '/nix/store/3iyw2a362yp26ldjk7xba9xg3z4432zj-mono-4.8.1.0.drv' failed with exit code 2;
       last 10 log lines:
       > #include <sys/sysmacros.h>
       >          ^~~~~~~~~~~~~~~~~
       > 1 error generated.
```
###### Things done
- Built on platform(s)
  - [x] x86_64-linux
  - [x] x86_64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170406
base-commit: ca8ba7ea093d80c6aa16062495fe27844829c989
