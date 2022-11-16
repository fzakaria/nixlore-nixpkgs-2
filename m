From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixes xcb error from qt, had to reenable WrapQtApps
Date: Wed, 16 Nov 2022 01:25:02 +0000
Message-ID: <200782.rc1023411933@nixpkgs.nixlore.dev>
In-Reply-To: <200782.rc1023294929@nixpkgs.nixlore.dev>
References: <200782@nixpkgs.nixlore.dev> <200782.rc1023294929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200782#discussion_r1023411933
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -63,7 +65,7 @@ python3Packages.buildPythonApplication rec {
>    ];
>  
>    dontWrapGapps = true;
> -  dontWrapQtApps = true;
> +  dontWrapQtApps = false;

If i have dontWrapQtApps = true, the error is present, with it false, the error is no longer present at least on my system running just xmonad, not plasma @SuperSandro2000
