From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gnome shell extensions: improvements
Date: Mon, 22 Nov 2021 07:50:45 +0000
Message-ID: <146953.rc754017834@nixpkgs.nixlore.dev>
In-Reply-To: <146953.rc753885449@nixpkgs.nixlore.dev>
References: <146953@nixpkgs.nixlore.dev> <146953.rc753885449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146953#discussion_r754017834
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30882,7 +30882,9 @@ with pkgs;
>    inherit (callPackage ../desktops/gnome/extensions { })
>      gnomeExtensions
>      gnome38Extensions
> -    gnome40Extensions;
> +    gnome40Extensions
> +    gnome41Extensions

Only alternative I can think of would be gnome.extensions41 and you probably don't like that either.
