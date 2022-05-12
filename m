From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages_14: 14.0.1 -> 14.0.3
Date: Thu, 12 May 2022 16:33:12 +0000
Message-ID: <171942.r971154987@nixpkgs.nixlore.dev>
In-Reply-To: <171942@nixpkgs.nixlore.dev>
References: <171942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171942#pullrequestreview-971154987
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Did this actually upgrade LLVM?

```
# clang --version
clang version 14.0.1
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/ai7dvk7wwar3bk81x6j17wyihydv211p-clang-14.0.3/bin
```

https://github.com/ggreif/nixpkgs/blob/8cd20ba948b165f2da5001d69482d4a0c016725b/pkgs/development/compilers/llvm/14/default.nix#L33 is unchanged
