From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-compiler: init at 0.9
Date: Tue, 07 Dec 2021 15:19:02 +0000
Message-ID: <148774.rc764098097@nixpkgs.nixlore.dev>
In-Reply-To: <148774.patch.4e3fcf681696@nixpkgs.nixlore.dev>
References: <148774@nixpkgs.nixlore.dev> <148774.patch.4e3fcf681696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148774#discussion_r764098097
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22270,6 +22270,8 @@ with pkgs;
>  
>    lsiutil = callPackage ../os-specific/linux/lsiutil { };
>  
> +  kaitai-struct-compiler = callPackage ../development/compilers/kaitai_struct { };

```suggestion
  kaitai-struct-compiler = callPackage ../development/compilers/kaitai-struct-compiler { };
```
