From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-kcc: init at 4.0.0
Date: Fri, 21 Aug 2020 15:32:11 +0000
Message-ID: <95891.rc474772808@nixpkgs.nixlore.dev>
In-Reply-To: <95891.patch.cfa59f2cdb7c@nixpkgs.nixlore.dev>
References: <95891@nixpkgs.nixlore.dev> <95891.patch.cfa59f2cdb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95891#discussion_r474772808
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9168,6 +9168,8 @@ in
>  
>    jwasm =  callPackage ../development/compilers/jwasm { };
>  
> +  knightos_cc = callPackage ../development/compilers/kcc { };

```suggestion
  knightos-kcc = callPackage ../development/compilers/kcc { };
```

Might be a bit nicer, since `kcc` is the name of the project.
