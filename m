From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvm 15, 16: add zstd support
Date: Wed, 21 Jun 2023 04:34:12 +0000
Message-ID: <238866.rc1236269111@nixpkgs.nixlore.dev>
In-Reply-To: <238866.r1489607874@nixpkgs.nixlore.dev>
References: <238866@nixpkgs.nixlore.dev> <238866.r1489607874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238866#discussion_r1236269111
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/llvm/default.nix b/pkgs/development/compilers/llvm/16/llvm/default.nix
> @@ -383,7 +385,10 @@ in
>    checkTarget = "check-all";
>  
>    # For the update script:
> -  passthru.monorepoSrc = monorepoSrc;
> +  # passthru.monorepoSrc = monorepoSrc;

```suggestion
passthru.monorepoSrc = monorepoSrc;
```

Let's leave `monorepoSrc` alone for now actually; I'd rather the comment didn't drift.
