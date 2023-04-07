From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfilemanager: unstable-2020-09-04 -> unstable-2021-02-20 and fix
Date: Fri, 07 Apr 2023 15:36:42 +0000
Message-ID: <225169.rc1160784512@nixpkgs.nixlore.dev>
In-Reply-To: <225169.patch.8ddb5204bc8c@nixpkgs.nixlore.dev>
References: <225169@nixpkgs.nixlore.dev> <225169.patch.8ddb5204bc8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225169#discussion_r1160784512
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29484,6 +29484,8 @@ with pkgs;
>  
>    dfasma = libsForQt5.callPackage ../applications/audio/dfasma { };
>  
> +  dfilemanager = libsForQt5.callPackage ../applications/file-managers/dfilemanager { };

I don't know why this is removed while `pkgs/applications/file-managers/dfilemanager/default.nix` remains
