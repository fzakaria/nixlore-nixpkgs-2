From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.0rc5 -> 11.0.0, enable on Darwin
Date: Thu, 15 Oct 2020 08:03:54 +0000
Message-ID: <99984.c708976227@nixpkgs.nixlore.dev>
In-Reply-To: <99984@nixpkgs.nixlore.dev>
References: <99984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99984#issuecomment-708976227
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is with compilert-rt:
```
CMake Error at cmake/Modules/AddCompilerRT.cmake:318 (add_library):
  No SOURCES given to target: clang_rt.builtins-i686
Call Stack (most recent call first):
  lib/builtins/CMakeLists.txt:636 (add_compiler_rt_runtime)
```

fixed it (at least for i686) in my PR targeting this PR-branch.
