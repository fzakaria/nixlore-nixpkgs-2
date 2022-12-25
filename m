From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Sun, 25 Dec 2022 18:54:10 +0000
Message-ID: <194634.rc1056987393@nixpkgs.nixlore.dev>
In-Reply-To: <194634.patch.2a58596dd248@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.patch.2a58596dd248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1056987393
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/llvm/gnu-install-dirs-polly.patch b/pkgs/development/compilers/llvm/15/llvm/gnu-install-dirs-polly.patch
> @@ -0,0 +1,102 @@
> +diff --git a/tools/polly/CMakeLists.txt b/tools/polly/CMakeLists.txt

Was this patch tested?

There's no path to get to an llvm15 with this included afaics in this PR:

```
$ nix search github:rrbutani/nixpkgs/feature/llvm-15 polly | grep 15
# empty
```

There are packages for older llvm versions if you take out the grep.
