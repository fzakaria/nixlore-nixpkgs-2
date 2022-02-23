From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Wed, 23 Feb 2022 16:40:54 +0000
Message-ID: <161003.rc813092424@nixpkgs.nixlore.dev>
In-Reply-To: <161003.r891362154@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev> <161003.r891362154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#discussion_r813092424
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -104,6 +104,7 @@ mkYarnPackage rec {
>      extraEntries = ''
>        StartupWMClass=element
>        MimeType=x-scheme-handler/element;
> +      X-macOS-Squircle=true

I wonder whether this should be the default?  From my experiance the majority of macOS Icons tend to be the squircle shape.  Having said that, if an application provides it's own icons it may not be expecting it to be that shape.
