From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Wed, 07 Sep 2022 01:24:03 +0000
Message-ID: <187960.rc964299186@nixpkgs.nixlore.dev>
In-Reply-To: <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r964299186
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32876,6 +32880,8 @@ with pkgs;
>  
>    legendary-gl = python38Packages.callPackage ../games/legendary-gl { };
>  
> +  gogdl = python38Packages.callPackage ../games/heroic/gogdl.nix { };

```suggestion
  gogdl = python3Packages.callPackage ../games/heroic/gogdl.nix { };
```
