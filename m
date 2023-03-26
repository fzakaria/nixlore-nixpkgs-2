From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_latest: 14 -> 15
Date: Sun, 26 Mar 2023 16:41:42 +0000
Message-ID: <213202.c1484153414@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1484153414
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the error messages actually do reference clang-14 but it's not obvious to me how/where that's coming from

swift seems to build its own llvm/clang from the apple's llvm fork?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/swift/sources.nix#L10
