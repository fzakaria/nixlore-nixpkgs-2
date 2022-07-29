From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: 0.40 -> 0.41, add darwin support
Date: Fri, 29 Jul 2022 16:31:21 +0000
Message-ID: <183716.rc933440122@nixpkgs.nixlore.dev>
In-Reply-To: <183716.patch.4acf603df206@nixpkgs.nixlore.dev>
References: <183716@nixpkgs.nixlore.dev> <183716.patch.4acf603df206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183716#discussion_r933440122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/phodav/default.nix b/pkgs/tools/networking/phodav/default.nix
> @@ -28,6 +41,6 @@ in stdenv.mkDerivation rec {
>      homepage = "https://wiki.gnome.org/phodav";
>      license = licenses.lgpl21;
>      maintainers = with maintainers; [ ];

Maybe consider adding yourself as maintainer here or the other packages
