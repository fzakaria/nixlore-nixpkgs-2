From: "wlib" <wlib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Start drafting an update for audacity: 2.4.2 -> 3.0.2
Date: Mon, 03 May 2021 20:23:10 +0000
Message-ID: <121618.rc625344209@nixpkgs.nixlore.dev>
In-Reply-To: <121618@nixpkgs.nixlore.dev>
References: <121618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121618#discussion_r625344209
X-GitHub-Login: wlib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22152,9 +22152,7 @@ in
>    audacious = libsForQt5.callPackage ../applications/audio/audacious { };
>    audaciousQt5 = audacious;
>  
> -  audacity-gtk2 = callPackage ../applications/audio/audacity { wxGTK = wxGTK31-gtk2; };
> -  audacity-gtk3 = callPackage ../applications/audio/audacity { wxGTK = wxGTK31-gtk3; };
> -  audacity = audacity-gtk2;
> +  audacity = callPackage ../applications/audio/audacity { };

Audacity says that gtk2 must be used, "as gtk3 is not yet fully supported". This is from the "building on linux" page I linked in this commit description.
