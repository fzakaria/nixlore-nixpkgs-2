From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_11: build from git
Date: Tue, 30 Mar 2021 15:30:34 +0000
Message-ID: <114828.c810357235@nixpkgs.nixlore.dev>
In-Reply-To: <114828@nixpkgs.nixlore.dev>
References: <114828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114828#issuecomment-810357235
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also +1 for this btw. I'd be in favor of merging such an implementation as e.g. `llvmPackages_git`. That way it also wouldn't have to immediately replace the existing implementation (could be improved and extended incrementally) which should make the initial PR easier (focusing e.g. on just `clang`, `lld`, and their dependencies as well as a nice and clean diff). Unfortunately I don't have enough time to work on this myself (but I might be able to help a bit).

Documentation and references:
- https://clang.llvm.org/get_started.html
- https://llvm.org/docs/GettingStarted.html
- https://llvm.org/docs/CMake.html
- https://github.com/archlinux/svntogit-packages/blob/packages/llvm/trunk/PKGBUILD
- https://wiki.archlinux.org/index.php/LLVM
