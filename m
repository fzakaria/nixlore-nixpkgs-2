From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Sat, 08 Apr 2023 17:25:03 +0000
Message-ID: <223282.c1500938780@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1500938780
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I think it's just because the `clang-lib` include directory is now at `lib/clang/16/include`, not `lib/clang/16.0.0/include`, 

> But I'm not sure whether that's actually the right solution.

Yup, this is exactly right; this is a [documented change in LLVM16](https://github.com/rrbutani/nixpkgs/blob/6712f1213c7d5e7cf2ded9740aa6b2571417a51e/pkgs/development/compilers/llvm3/common/default.nix#L152-L156).
