From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Sat, 15 Aug 2020 07:07:39 +0000
Message-ID: <95437.rc470947906@nixpkgs.nixlore.dev>
In-Reply-To: <95437.rc470851884@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.rc470851884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r470947906
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -1,50 +1,59 @@
> [...]
> -    setuptools-git
>      intltool
> -
> +    file
>      wrapGAppsHook
>    ];
> +  # Fix CDLL python calls for non absolute paths of xorg libraries
> +  preBuild = ''

Thanks for the link, bookmarked it. Used `postPatch`.
