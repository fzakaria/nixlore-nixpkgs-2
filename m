From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: 12 -> 13
Date: Mon, 29 May 2023 19:46:13 +0000
Message-ID: <234858.c1567461433@nixpkgs.nixlore.dev>
In-Reply-To: <234858@nixpkgs.nixlore.dev>
References: <234858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234858#issuecomment-1567461433
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to draft. I'll undraft it when I'll fix all the known issues related to my `nixos/system`.

After that I plan to request a hydra jobset to find the rest of failures. I think we expect order ~200 broken packages `nixpkgs`-wide.

Known failures (and fixes):
- [x] `abseil-cpp`: https://github.com/NixOS/nixpkgs/pull/234884
- [x] `gcc13` (`pkgsCross.mingwW64.stdenv.cc.cc`): https://github.com/NixOS/nixpkgs/pull/234887
- [ ] `givaro`: https://github.com/NixOS/nixpkgs/pull/242446
- [x] `graphite2`: https://github.com/NixOS/nixpkgs/pull/234886
  - pending upstream fix: https://github.com/silnrsi/graphite/pull/74
- [x] `llvm{10..13}`: https://github.com/NixOS/nixpkgs/pull/234957
- [ ] llvmPackages.compiler-rt-libc:
- [x] `nlohmann_json`: https://github.com/NixOS/nixpkgs/pull/234882
- [x] pkgsCross.mingwW64.windows.mcfgthreads: https://github.com/NixOS/nixpkgs/pull/236598
- [x] `nss`: https://github.com/NixOS/nixpkgs/pull/234872
- [x] `openexr`: https://github.com/NixOS/nixpkgs/pull/234876
- [x] `zeromq`: https://github.com/NixOS/nixpkgs/pull/234879
