From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.11.0 -> 4.12.4
Date: Sun, 09 Aug 2020 17:02:36 +0000
Message-ID: <95002.c671076364@nixpkgs.nixlore.dev>
In-Reply-To: <95002@nixpkgs.nixlore.dev>
References: <95002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95002#issuecomment-671076364
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not related to our pr, but I'm unable to build this due to clang failing to build:

```
builder for '/nix/store/mbgyhgjzwkmmcp8aia4ikdpc5skvjcrc-clang-10.0.1.drv' failed with exit code 1; last 10 log lines:

  CMake Error at /nix/store/szq3jbixhpclajqmhkn8bnm6ni23096j-llvm-10.0.1/lib/cmake/llvm/AddLLVM.cmake:447 (add_library):
    No SOURCES given to target: obj.clangCodeGen
  Call Stack (most recent call first):
    cmake/modules/AddClang.cmake:100 (llvm_add_library)
    lib/CodeGen/CMakeLists.txt:41 (add_clang_library)


  CMake Generate step failed.  Build files cannot be regenerated correctly.
  builder for '/nix/store/mbgyhgjzwkmmcp8aia4ikdpc5skvjcrc-clang-10.0.1.drv' failed with exit code 1
```
