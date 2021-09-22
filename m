From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc48, gcc49: apply upstream fix for gcc-11
Date: Wed, 22 Sep 2021 19:50:02 +0000
Message-ID: <138979.rc714260514@nixpkgs.nixlore.dev>
In-Reply-To: <138979@nixpkgs.nixlore.dev>
References: <138979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138979#discussion_r714260514
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/char-reload-4.patch b/pkgs/development/compilers/gcc/char-reload-4.patch
> @@ -0,0 +1,14 @@
> [...]
> +      value indicates the level of indirect addressing supported, e.g., two
> +      means that (MEM (MEM (REG n))) is also valid if (REG n) does not get
> +      a hard register.  */
> +-  bool x_spill_indirect_levels;
> ++  unsigned char x_spill_indirect_levels;
> + 
> +   /* True if caller-save has been reinitialized.  */
> +   bool x_caller_save_initialized_p;

```suggestion
```
