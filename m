From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: 13.0.0-rc1 -> 13.0.0-rc2
Date: Fri, 27 Aug 2021 19:14:33 +0000
Message-ID: <135923.c907420515@nixpkgs.nixlore.dev>
In-Reply-To: <135923@nixpkgs.nixlore.dev>
References: <135923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135923#issuecomment-907420515
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135923` at f9f7164d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- lld_13 <https://gist.github.com/bf752e98b1945e633a0eaf01d895dc83> (llvmPackages_13.lld)
- llvmPackages_13.clang-manpages <https://gist.github.com/566501fbf8c7f7158562d47f9ceab9e4>
- llvmPackages_13.compiler-rt <https://gist.github.com/dc724ded7f4eb4444471e7320689af1b> (llvmPackages_13.compiler-rt-libc ,llvmPackages_13.compiler-rt-no-libc)
- llvmPackages_13.libcxx <https://gist.github.com/83726031f4fb2cae3ef590ce5e07d865>
- llvm_13 <https://gist.github.com/a06466421d618ca53b53632b1619e48b> (llvmPackages_13.llvm)
- llvmPackages_13.llvm-manpages <https://gist.github.com/8091bddf8df0f1c89b3d345605ff2eb3>
- llvmPackages_13.openmp <https://gist.github.com/b9b12cbbcc0e55114b89552278b9ed48>

  29 packages skipped due to time constraints:

- emscripten
- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- ...

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
