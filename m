From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldb: fix python lldb library
Date: Mon, 07 Jun 2021 17:11:12 +0000
Message-ID: <126091.c856112931@nixpkgs.nixlore.dev>
In-Reply-To: <126091@nixpkgs.nixlore.dev>
References: <126091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126091#issuecomment-856112931
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126091` at fa865a6b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- jucipp <https://gist.github.com/8f2d045a04ab0a28bf8440a75e0a8661>
- lldb_5 <https://gist.github.com/9d4570680db48b8e6a32f4571df194e6> (llvmPackages_5.lldb)
- lldb_7 <https://gist.github.com/2e98fae1231e125a52b46320ef926caf> (llvmPackages.lldb ,llvmPackages_7.lldb)

  7 packages skipped due to time constraints:

- lldb (lldb_11 ,llvmPackages_11.lldb ,llvmPackages_latest.lldb)
- lldb_10 (llvmPackages_10.lldb)
- lldb_12 (llvmPackages_12.lldb)
- lldb_6 (llvmPackages_6.lldb)
- lldb_8 (llvmPackages_8.lldb ,vscode-extensions.llvm-org.lldb-vscode)
- lldb_9 (llvmPackages_9.lldb)
- vscode-extensions.vadimcn.vscode-lldb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126091` at fa865a6b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- coreclr <https://gist.github.com/389e1d4a7f9988235d0966aa1cdf620f>
- jucipp <https://gist.github.com/856c5236593ee70d76a5e9d97175fe84>
- lldb_5 <https://gist.github.com/c0cd1234d77747567bd407729f3d6dd9> (llvmPackages_5.lldb)
- lldb_7 <https://gist.github.com/6b5cd47d4ddefc2fc03f264853a4ace5> (llvmPackages.lldb ,llvmPackages_7.lldb)

  7 packages skipped due to time constraints:

- lldb (lldb_11 ,llvmPackages_11.lldb ,llvmPackages_latest.lldb)
- lldb_10 (llvmPackages_10.lldb)
- lldb_12 (llvmPackages_12.lldb)
- lldb_6 (llvmPackages_6.lldb)
- lldb_8 (llvmPackages_8.lldb ,vscode-extensions.llvm-org.lldb-vscode)
- lldb_9 (llvmPackages_9.lldb)
- vscode-extensions.vadimcn.vscode-lldb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
