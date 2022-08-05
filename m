From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] omini-gtk-theme: init at unstable-2021-03-30
Date: Fri, 05 Aug 2022 01:01:12 +0000
Message-ID: <184020.rc938361421@nixpkgs.nixlore.dev>
In-Reply-To: <184020.patch.ca2b117c5d4a@nixpkgs.nixlore.dev>
References: <184020@nixpkgs.nixlore.dev> <184020.patch.ca2b117c5d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184020#discussion_r938361421
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25243,6 +25243,8 @@ with pkgs;
>  
>    oldsindhi = callPackage ../data/fonts/oldsindhi { };
>  
> +  omni-theme-gtk = callPackage ../data/themes/omni-theme-gtk { };

```suggestion
  omni-gtk-theme = callPackage ../data/themes/omni-gtk-theme { };
```
