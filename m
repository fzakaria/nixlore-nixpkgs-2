From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixes xcb error from qt, had to reenable WrapQtApps
Date: Fri, 25 Nov 2022 20:36:43 +0000
Message-ID: <200782.rc1032679364@nixpkgs.nixlore.dev>
In-Reply-To: <200782.rc1028444925@nixpkgs.nixlore.dev>
References: <200782@nixpkgs.nixlore.dev> <200782.rc1028444925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200782#discussion_r1032679364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -63,7 +64,7 @@ python3Packages.buildPythonApplication rec {
>    ];
>  
>    dontWrapGapps = true;
> -  dontWrapQtApps = true;
> +  dontWrapQtApps = false;
>  
>    makeWrapperArgs = [
>      "\${gappsWrapperArgs[@]}"

Carried that over to #202908 because that looks broken to me.
