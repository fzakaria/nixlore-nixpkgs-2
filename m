From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 16:14:53 +0000
Message-ID: <217229.rc1112139731@nixpkgs.nixlore.dev>
In-Reply-To: <217229.patch.3133ee940ec0@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.patch.3133ee940ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112139731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18917,6 +18917,10 @@ with pkgs;
>  
>    ytt = callPackage ../development/tools/ytt {};
>  
> +  zigmod = callPackage ../development/tools/zigmod {
> +      zig = zig_0_10;

```suggestion
    zig = zig_0_10;
```
