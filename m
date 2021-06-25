From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape-extensions.applytransforms: 0.0.0+unstable=2021-05-11
Date: Fri, 25 Jun 2021 08:52:41 +0000
Message-ID: <128037.rc658603386@nixpkgs.nixlore.dev>
In-Reply-To: <128037.patch.75ea980211fc@nixpkgs.nixlore.dev>
References: <128037@nixpkgs.nixlore.dev> <128037.patch.75ea980211fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128037#discussion_r658603386
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
> @@ -2,9 +2,12 @@
>  , fetchFromGitHub
>  , runCommand
>  , inkcut
> +, callPackage
>  }:
>  
>  {
> +  applytransforms = callPackage ./extensions/applytransforms { };

I guess it's time to move all extensions to their own files, good start :+1:
