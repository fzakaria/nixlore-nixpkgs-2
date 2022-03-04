From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimgolf: init at 0.5.0
Date: Fri, 04 Mar 2022 10:57:40 +0000
Message-ID: <157642.rc819471694@nixpkgs.nixlore.dev>
In-Reply-To: <157642.patch.ea99ceb17670@nixpkgs.nixlore.dev>
References: <157642@nixpkgs.nixlore.dev> <157642.patch.ea99ceb17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157642#discussion_r819471694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29500,6 +29500,8 @@ with pkgs;
>  
>    qtile = callPackage ../applications/window-managers/qtile { };
>  
> +  vimgolf = callPackage ../games/vimgolf/default.nix { };

```suggestion
  vimgolf = callPackage ../games/vimgolf { };
```
