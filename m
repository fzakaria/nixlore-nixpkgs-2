From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixes xcb error from qt, had to reenable WrapQtApps
Date: Tue, 15 Nov 2022 21:54:03 +0000
Message-ID: <200782.rc1023294929@nixpkgs.nixlore.dev>
In-Reply-To: <200782@nixpkgs.nixlore.dev>
References: <200782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200782#discussion_r1023294929
X-GitHub-Login: SuperSandro2000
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

We want to keep this, otherwise we double wrap the binaries.
