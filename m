From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zhixi: init at 2.1.3.1
Date: Tue, 03 Oct 2023 10:32:34 +0000
Message-ID: <258760.rc1343884377@nixpkgs.nixlore.dev>
In-Reply-To: <258760.r1654882147@nixpkgs.nixlore.dev>
References: <258760@nixpkgs.nixlore.dev> <258760.r1654882147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258760#discussion_r1343884377
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32940,6 +32940,8 @@ with pkgs;
>  
>    wmfs = callPackage ../applications/window-managers/wmfs { };
>  
> +  zhixi = callPackage ../by-name/zh/zhixi/package.nix { };
> +

You should be able to remove this line now, since the package is in `pkgs/by-name`
```suggestion
```
