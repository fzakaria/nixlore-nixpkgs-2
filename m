From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Wed, 28 Oct 2020 16:06:31 +0000
Message-ID: <101933.c718037705@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-718037705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101933` [1](https://github.com/Mic92/nixpkgs-review) run on x86_64-darwin

  1 package failed to build:

- julia_15
```
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_LIBDIR
    LIB_INSTALL_DIR


-- Build files have been written to: /tmp/nix-build-julia-1.5.2.drv-0/source/deps/scratch/llvm-9.0.1/build_Release
make: *** [Makefile:60: julia-deps] Error 2
```
