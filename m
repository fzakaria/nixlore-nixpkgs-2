From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mail-notification: remove
Date: Fri, 20 Aug 2021 20:18:47 +0000
Message-ID: <134976.rc693197486@nixpkgs.nixlore.dev>
In-Reply-To: <134976.patch.4fc2250cedc9@nixpkgs.nixlore.dev>
References: <134976@nixpkgs.nixlore.dev> <134976.patch.4fc2250cedc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134976#discussion_r693197486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25814,8 +25814,6 @@ with pkgs;
>  
>    magic-wormhole = with python3Packages; toPythonApplication magic-wormhole;
>  
> -  mail-notification = callPackage ../desktops/gnome-2/desktop/mail-notification {};

I think we should add an alias.
