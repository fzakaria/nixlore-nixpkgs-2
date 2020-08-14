From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Fri, 14 Aug 2020 20:32:16 +0000
Message-ID: <95437.rc470852127@nixpkgs.nixlore.dev>
In-Reply-To: <95437.rc470851884@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.rc470851884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r470852127
X-GitHub-Login: jtojnar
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

Also it should be down, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
