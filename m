From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Fri, 28 Jul 2023 11:41:41 +0000
Message-ID: <245677.rc1277442182@nixpkgs.nixlore.dev>
In-Reply-To: <245677.patch.1d410781774c@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev> <245677.patch.1d410781774c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#discussion_r1277442182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -380,6 +380,8 @@ in {
>  
>      lenovo-legion-module = callPackage ../os-specific/linux/lenovo-legion { };
>  
> +    linux-gpib-kernel = callPackage ../applications/science/electronics/linux-gpib/linux-gpib-kernel { };

```suggestion
    linux-gpib = callPackage ../applications/science/electronics/linux-gpib/linux-gpib { };
```
we could also name the packages the same since they are in different package sets
