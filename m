From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_qgis:_3.26.0_=E2=86=92_3.26.1,_qgis-ltr:_3.22.8?= =?utf-8?q?_=E2=86=92_3.22.9?=
Date: Mon, 18 Jul 2022 11:25:13 +0000
Message-ID: <181624.rc923253096@nixpkgs.nixlore.dev>
In-Reply-To: <181624.patch.6366d8748870@nixpkgs.nixlore.dev>
References: <181624@nixpkgs.nixlore.dev> <181624.patch.6366d8748870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181624#discussion_r923253096
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25526,6 +25519,38 @@ with pkgs;
>  
>    zuki-themes = callPackage ../data/themes/zuki { };
>  
> +  ### APPLICATIONS / GIS

I'm not sure about this grouping, do we do it on any other place? The current structure of all-packages is messy, but I think there should be some kind of standardisation process before actively changing the grouping from top-level categories to something else.
