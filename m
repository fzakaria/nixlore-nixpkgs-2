From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: move excludePackages option for consistency
Date: Wed, 15 Mar 2023 21:54:22 +0000
Message-ID: <221376.rc1137813335@nixpkgs.nixlore.dev>
In-Reply-To: <221376.patch.62b3fd5fd2f2@nixpkgs.nixlore.dev>
References: <221376@nixpkgs.nixlore.dev> <221376.patch.62b3fd5fd2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221376#discussion_r1137813335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -114,6 +114,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `llvmPackages_rocm.llvm` will not contain `clang` or `compiler-rt`. `llvmPackages_rocm.clang` will not contain `llvm`. `llvmPackages_rocm.clangNoCompilerRt` has been removed in favor of using `llvmPackages_rocm.clang-unwrapped`.
>  
> +- `services.xserver.desktopManager.plasma5.excludePackages` has been moved to `environment.plasma5.excludePackages`, for consistency with other DEs

```suggestion
- `services.xserver.desktopManager.plasma5.excludePackages` has been moved to `environment.plasma5.excludePackages`, for consistency with other desktop environments.
```
