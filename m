From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Sat, 09 Sep 2023 17:05:36 +0000
Message-ID: <247042.rc1320609988@nixpkgs.nixlore.dev>
In-Reply-To: <247042.patch.7d8f460569b0@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.patch.7d8f460569b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1320609988
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3511,6 +3511,8 @@ with pkgs;
>  
>    bkyml = callPackage ../tools/misc/bkyml { };
>  
> +  blackmagicDesktopVideo = callPackage ../tools/video/blackmagic-desktop-video { };

```suggestion
  blackmagic-desktop-video = callPackage ../tools/video/blackmagic-desktop-video { };
```

remember to change it elsewhere too
