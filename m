From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Tue, 06 Sep 2022 06:39:31 +0000
Message-ID: <170466.rc963307876@nixpkgs.nixlore.dev>
In-Reply-To: <170466.r1097012533@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev> <170466.r1097012533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#discussion_r963307876
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -227,6 +227,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
>  
>    telepathy = callPackage ../development/libraries/telepathy/qt { };
>  
> +  tokodon = callPackage ../applications/misc/tokodon { };

Oh sorry I guess I was wrong with the file `qt5-packages.nix`. It would be better to move it to `all-packages.nix` with a line like this:
```
zokodon = libsForQt5.callPackage ../applications/misc/tokodon { };
```
Sorry for my mistake
