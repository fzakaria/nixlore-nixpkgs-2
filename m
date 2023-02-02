From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riscv-gnu-toolchain-*: init at 2023.01.04
Date: Thu, 02 Feb 2023 14:39:27 +0000
Message-ID: <214185.rc1094617620@nixpkgs.nixlore.dev>
In-Reply-To: <214185@nixpkgs.nixlore.dev>
References: <214185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214185#discussion_r1094617620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/riscv-gnu-toolchain/nodotgit.patch b/pkgs/development/compilers/riscv-gnu-toolchain/nodotgit.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -279,9 +279,7 @@ GCCPKGVER :=
> + endif
> + 
> + $(srcdir)/%/.git:
> +-	cd $(srcdir) && \
> +-	flock `git rev-parse --git-dir`/config git submodule init $(dir $@) && \
> +-	flock `git rev-parse --git-dir`/config git submodule update $(dir $@)
> ++	true

```suggestion
```
Isn't this the same?
