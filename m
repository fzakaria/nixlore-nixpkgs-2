From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: remove cc dependency on aarch64-darwin
Date: Fri, 04 Aug 2023 21:12:15 +0000
Message-ID: <247164.c1666185600@nixpkgs.nixlore.dev>
In-Reply-To: <247164@nixpkgs.nixlore.dev>
References: <247164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247164#issuecomment-1666185600
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! From ofborg:

```
error: builder for '/nix/store/wbw4m0379blgpwy4jzvmylzzg80nhvvh-make-binary-wrapper-test-cross.drv' failed with exit code 1;
       last 1 log lines:
       > expected x86_64, got Advanced Micro Devices X86-64
       For full logs, run 'nix log /nix/store/wbw4m0379blgpwy4jzvmylzzg80nhvvh-make-binary-wrapper-test-cross.drv'.
error: 1 dependencies of derivation '/nix/store/3vh8nzn9y75bm8ij6056kb1b4xdhbgd3-make-binary-wrapper-tests.drv' failed to build
```
