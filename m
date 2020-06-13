From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmag: init at 19.12.3
Date: Sat, 13 Jun 2020 18:14:23 +0000
Message-ID: <89543.rc439758028@nixpkgs.nixlore.dev>
In-Reply-To: <89543.patch.1324be8220b4@nixpkgs.nixlore.dev>
References: <89543@nixpkgs.nixlore.dev> <89543.patch.1324be8220b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89543#discussion_r439758028
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kmag.nix b/pkgs/applications/kde/kmag.nix
> @@ -0,0 +1,17 @@
> [...]
> +, kconfig, kio, ktextwidgets, kxmlgui
> +}:
> +
> +mkDerivation {
> +  name = "kmag";
> +  nativeBuildInputs = [ extra-cmake-modules ];
> +  buildInputs = [ kdoctools kxmlgui kio ];
> +  meta = {

How about `description = "A screen magnifier for KDE";`
