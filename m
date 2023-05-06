From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furtherance: 1.6.0 -> 1.7.0
Date: Sat, 06 May 2023 10:05:08 +0000
Message-ID: <230249.rc1186674493@nixpkgs.nixlore.dev>
In-Reply-To: <230249.patch.ee18e6dd4bc7@nixpkgs.nixlore.dev>
References: <230249@nixpkgs.nixlore.dev> <230249.patch.ee18e6dd4bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230249#discussion_r1186674493
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -30,13 +31,7 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [
> -    dbus
> -    glib
> -    gtk4
> -    libadwaita
> -    sqlite
> -  ];
> +  buildInputs = [ dbus glib gtk4 libadwaita sqlite ];

Why this format change? This only makes future diffs less easy to review.
