From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 13:11:38 +0000
Message-ID: <98044.rc488654318@nixpkgs.nixlore.dev>
In-Reply-To: <98044.patch.2cebafe5ba75@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.patch.2cebafe5ba75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488654318
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1124,6 +1124,8 @@ in
>  
>    passExtensions = recurseIntoAttrs pass.extensions;
>  
> +  passwordsafe = callPackage ../applications/misc/passwordsafe { };

Probably should be gnome-passwordsafe since that is what you called it. Looks like there is something else called passwordsafe too: https://repology.org/projects/?search=passwordsafe
```suggestion
  gnome-passwordsafe = callPackage ../applications/misc/gnome-passwordsafe { };
```
