From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] spirv-llvm-translator: 8.0.1 -> 12.0.0
Date: Tue, 13 Jul 2021 21:49:20 +0000
Message-ID: <130127.c879425740@nixpkgs.nixlore.dev>
In-Reply-To: <130127@nixpkgs.nixlore.dev>
References: <130127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130127#issuecomment-879425740
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130127` at 46fa406d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- Literate
- dtools
- gtkd
- intel-compute-runtime
- onedrive
- rund
- tilix

  3 packages failed to build:

- intel-graphics-compiler <https://gist.github.com/ff555abf71d62765884218d0fa39f461>
- opencl-clang <https://gist.github.com/5606d9815820257bd7742ba15c21f834>
- spirv-llvm-translator <https://gist.github.com/62409c9369768fa20b6d042dd5854308>

  4 packages skipped due to time constraints:

- lldb (lldb_12 ,llvmPackages_12.lldb ,llvmPackages_latest.lldb)
- lldb_10 (llvmPackages_10.lldb)
- lldb_11 (llvmPackages_11.lldb)
- vscode-extensions.vadimcn.vscode-lldb

  2 packages built successfully:

- lit
- lldb_9 (llvmPackages_9.lldb)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130127` at 46fa406d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- intel-graphics-compiler <https://gist.github.com/24bac993ef84bfdfa3690d1e37ddd9c0>
- opencl-clang <https://gist.github.com/20414138a093665a59991f9fe495cc6a>
- spirv-llvm-translator <https://gist.github.com/9a58e07779b36b86dfe75b55bd6ebf74>

  6 packages skipped due to time constraints:

- intel-compute-runtime
- lldb (lldb_12 ,llvmPackages_12.lldb ,llvmPackages_latest.lldb)
- lldb_10 (llvmPackages_10.lldb)
- lldb_11 (llvmPackages_11.lldb)
- lldb_9 (llvmPackages_9.lldb)
- vscode-extensions.vadimcn.vscode-lldb

  12 packages built successfully:

- Literate
- cheesecutter
- dtools
- dub
- gtkd
- ldc
- lit
- lumpy
- onedrive
- rund
- sambamba
- tilix

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
