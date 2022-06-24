From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnotify: init at unstable-2022-02-18
Date: Fri, 24 Jun 2022 14:27:28 +0000
Message-ID: <178814.rc906120033@nixpkgs.nixlore.dev>
In-Reply-To: <178814.patch.5582379b29c9@nixpkgs.nixlore.dev>
References: <178814@nixpkgs.nixlore.dev> <178814.patch.5582379b29c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178814#discussion_r906120033
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9540,6 +9540,8 @@ with pkgs;
>  
>    pm2 = nodePackages.pm2;
>  
> +  pmenu = callPackage ../tools/X11/pmenu { };
> +

```suggestion
```
