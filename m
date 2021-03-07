From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: init at 0.0.1
Date: Sun, 07 Mar 2021 02:43:45 +0000
Message-ID: <114436.rc588962049@nixpkgs.nixlore.dev>
In-Reply-To: <114436.patch.4f7156d54f9c@nixpkgs.nixlore.dev>
References: <114436@nixpkgs.nixlore.dev> <114436.patch.4f7156d54f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114436#discussion_r588962049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1603,6 +1603,8 @@ in
>  
>    bat-extras = recurseIntoAttrs (callPackages ../tools/misc/bat-extras { });
>  
> +  beauty-line-icon-theme = callPackage ../data/icons/beauty-line-icon-theme { };

```suggestion
  beauty-line-icon-theme = callPackage ../data/icons/beauty-line-icon-theme {
    inherit (plasma5Packages) breeze-icons;
  };
```
