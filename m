From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.65.2 -> 0.66.1, pin nodejs to 16_x
Date: Mon, 05 Sep 2022 15:26:38 +0000
Message-ID: <189868.rc963007912@nixpkgs.nixlore.dev>
In-Reply-To: <189868.patch.1f3937158bc5@nixpkgs.nixlore.dev>
References: <189868@nixpkgs.nixlore.dev> <189868.patch.1f3937158bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189868#discussion_r963007912
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23041,7 +23041,13 @@ with pkgs;
>  
>    onlyoffice-documentserver = callPackage ../servers/onlyoffice-documentserver { };
>  
> -  outline = callPackage ../servers/web-apps/outline { };
> +  outline = callPackage ../servers/web-apps/outline (

I'm not sure why you need to do all this, why not just `nodejs = nodejs-16_x;` (I think we are in a `rec`) ?
