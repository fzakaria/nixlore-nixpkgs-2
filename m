From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhdl-ls: init at 0.64.0
Date: Tue, 21 Mar 2023 18:51:53 +0000
Message-ID: <222395.rc1143862461@nixpkgs.nixlore.dev>
In-Reply-To: <222395.patch.b6a8afe44838@nixpkgs.nixlore.dev>
References: <222395@nixpkgs.nixlore.dev> <222395.patch.b6a8afe44838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222395#discussion_r1143862461
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13199,6 +13199,8 @@ with pkgs;
>  
>    vhd2vl = callPackage ../applications/science/electronics/vhd2vl { };
>  
> +  vhdl_ls = callPackage ../development/tools/language-servers/vhdl_ls { };

```suggestion
  vhdl-ls = callPackage ../development/tools/language-servers/vhdl-ls { };
```
