From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valentina: downgrade qt to 5.12
Date: Mon, 10 May 2021 17:20:55 +0000
Message-ID: <122211.rc629537228@nixpkgs.nixlore.dev>
In-Reply-To: <122211.patch.5be016d6fe87@nixpkgs.nixlore.dev>
References: <122211@nixpkgs.nixlore.dev> <122211.patch.5be016d6fe87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122211#discussion_r629537228
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26582,7 +26582,7 @@ in
>  
>    utox = callPackage ../applications/networking/instant-messengers/utox { };
>  
> -  valentina = libsForQt514.callPackage ../applications/misc/valentina { };
> +  valentina = libsForQt512.callPackage ../applications/misc/valentina { };

In anycase, if the PR will be merged as is, please add:

```suggestion
  # Version 0.8.x or above should support qt5.15
  valentina = libsForQt512.callPackage ../applications/misc/valentina { };
```
