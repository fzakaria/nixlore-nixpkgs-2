From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crabz: fix darwin build
Date: Sat, 30 Oct 2021 23:47:25 +0000
Message-ID: <143861.c955608829@nixpkgs.nixlore.dev>
In-Reply-To: <143861@nixpkgs.nixlore.dev>
References: <143861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143861#issuecomment-955608829
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is still failing for me with the same error:

```
   Compiling crabz v0.7.2 (/private/tmp/nix-build-crabz-0.7.2.drv-0/source)
error: linking with `/nix/store/s5yid9p7xgdn2bnh6yys2817y1a71jpr-clang-wrapper-7.1.0/bin/cc` fa
  |
  = note: "/nix/store/s5yid9p7xgdn2bnh6yys2817y1a71jpr-clang-wrapper-7.1.0/bin/cc" "-m64" "-arc
  = note: ld: framework not found System
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
          

error: could not compile `crabz` due to previous error
```
