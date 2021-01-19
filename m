From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tecoc: 20150606 -> unstable-2020-11-03
Date: Tue, 19 Jan 2021 15:38:51 +0000
Message-ID: <109848.rc560271137@nixpkgs.nixlore.dev>
In-Reply-To: <109848@nixpkgs.nixlore.dev>
References: <109848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109848#discussion_r560271137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/tangram/default.nix b/pkgs/applications/networking/instant-messengers/tangram/default.nix
> @@ -15,7 +31,14 @@ stdenv.mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> -  buildInputs = [ gdk-pixbuf gjs glib gsettings-desktop-schemas gtk3 webkitgtk ];

I don't think anything got changed here. It would be probably better to revert this.
