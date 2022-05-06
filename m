From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi-rbw : init at 0.5.0
Date: Fri, 06 May 2022 23:30:10 +0000
Message-ID: <171160.rc867265301@nixpkgs.nixlore.dev>
In-Reply-To: <171160.patch.30399a86fd9f@nixpkgs.nixlore.dev>
References: <171160@nixpkgs.nixlore.dev> <171160.patch.30399a86fd9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171160#discussion_r867265301
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28175,6 +28175,8 @@ with pkgs;
>  
>    rofi-pulse-select = callPackage ../applications/audio/rofi-pulse-select { };
>  
> +  rofi-rbw = callPackage ../applications/misc/rofi-rbw { };

```suggestion
  rofi-rbw = python3Packages.callPackage ../applications/misc/rofi-rbw { };
```

From @gador recommendations, this would be also needed
