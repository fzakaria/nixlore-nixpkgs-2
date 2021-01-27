From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Wed, 27 Jan 2021 20:03:35 +0000
Message-ID: <109585.rc565597464@nixpkgs.nixlore.dev>
In-Reply-To: <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev> <109585.patch.6c1035033f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#discussion_r565597464
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20322,6 +20322,10 @@ in
>  
>    greybird = callPackage ../data/themes/greybird { };
>  
> +  gruvbox-dark-gtk = callPackage ../data/themes/gruvbox-dark-gtk { };
> +
> +  gruvbox-dark-icons-gtk = callPackage ../data/icons/gruvbox-dark-icons-gtk { };

```suggestion
  gruvbox-dark-icons-gtk = callPackage ../data/icons/gruvbox-dark-icons-gtk {
    inherit (plasma5Packages) breeze-icons;
  };
```
