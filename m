From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12: Improve and extend the meta attributes
Date: Thu, 15 Apr 2021 17:07:25 +0000
Message-ID: <119550.c820590029@nixpkgs.nixlore.dev>
In-Reply-To: <119550@nixpkgs.nixlore.dev>
References: <119550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119550#issuecomment-820590029
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119550` at 28887e7f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- llvmPackages_12.clang-manpages
- llvmPackages_12.compiler-rt

  1 package built successfully:

- llvmPackages_12.libunwind

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/llvm/12/compiler-rt/default.nix:52:5:
```
   |
52 |     ./compiler-rt-codesign.patch # Revert compiler-rt commit that makes codesign mandatory
   |     ^
```
