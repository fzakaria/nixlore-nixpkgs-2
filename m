From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update retdec to v4.0
Date: Sun, 23 Oct 2022 10:49:47 +0000
Message-ID: <197351.c1288084627@nixpkgs.nixlore.dev>
In-Reply-To: <197351@nixpkgs.nixlore.dev>
References: <197351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197351#issuecomment-1288084627
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building this myself, but building the current derivation already gives me errors:

```
CMake Error at /build/source/build/external/src/googletest-stamp/googletest-build-Release.cmak>
  Command failed: 2

   'make'

  See also

    /build/source/build/external/src/googletest-stamp/googletest-build-*.log
```

And at the end:

```
[100%] Built target LLVMScalarOpts
[ 13%] No install step for 'llvm-project'
[ 13%] Completed 'llvm-project'
[ 13%] Built target llvm-project
make: *** [Makefile:136: all] Error 2
```
