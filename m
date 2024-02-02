From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Fri, 02 Feb 2024 03:32:04 +0000
Message-ID: <217060.rc1475479894@nixpkgs.nixlore.dev>
In-Reply-To: <217060.patch.a28ed9bb2511@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev> <217060.patch.a28ed9bb2511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#discussion_r1475479894
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix b/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
> @@ -72,10 +71,6 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
> -  passthru = {
> -    inherit listparser;
> -  };
> -
>    meta = with lib; {
>      description = "An RSS/Atom feed reader for GNOME";
>      homepage = "https://gitlab.gnome.org/World/gfeeds";

Please also add `mainProgram`.
