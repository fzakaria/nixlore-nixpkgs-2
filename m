From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayest-workstyle: init at 1.3.0
Date: Wed, 31 Aug 2022 15:17:35 +0000
Message-ID: <188994.rc959717088@nixpkgs.nixlore.dev>
In-Reply-To: <188994.patch.cc0f5950c299@nixpkgs.nixlore.dev>
References: <188994@nixpkgs.nixlore.dev> <188994.patch.cc0f5950c299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188994#discussion_r959717088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28274,6 +28274,8 @@ with pkgs;
>  
>    swaynag-battery = callPackage ../applications/misc/swaynag-battery {};
>  
> +  swayest-workstyle = callPackage ../applications/window-managers/sway/swayest-workstyle.nix { };

Normally we do one directory for each package or very close related packages, not for a package family. 
```suggestion
  swayest-workstyle = callPackage ../applications/window-managers/sway/swayest-workstyle { };
```
