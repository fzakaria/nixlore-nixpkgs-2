From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigdigger: init at 0.3.0
Date: Fri, 07 Oct 2022 22:43:19 +0000
Message-ID: <195000.rc990537366@nixpkgs.nixlore.dev>
In-Reply-To: <195000.patch.b9e2097a7431@nixpkgs.nixlore.dev>
References: <195000@nixpkgs.nixlore.dev> <195000.patch.b9e2097a7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195000#discussion_r990537366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22051,6 +22057,12 @@ with pkgs;
>  
>    splat = callPackage ../applications/radio/splat { };
>  
> +  suscan = callPackage ../applications/radio/suscan { };
> +
> +  suwidgets = callPackage ../applications/radio/suwidgets {
> +    inherit (libsForQt5) qmake qtbase;
> +  };

```suggestion
  suwidgets = libsForQt5.callPackage ../applications/radio/suwidgets { };
```
