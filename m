From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: assorted KDE-related updates and cleanups
Date: Sat, 18 Mar 2023 15:00:01 +0000
Message-ID: <221839.rc1141031220@nixpkgs.nixlore.dev>
In-Reply-To: <221839.rc1141030937@nixpkgs.nixlore.dev>
References: <221839@nixpkgs.nixlore.dev> <221839.rc1141030937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221839#discussion_r1141031220
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ktextaddons/default.nix b/pkgs/development/libraries/ktextaddons/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  nativeBuildInputs = [ cmake extra-cmake-modules ];
> +  buildInputs = [ karchive kconfigwidgets kcoreaddons ki18n kxmlgui qtkeychain ];
> +
> +  meta = with lib; {
> +    description = "Various text handling addons for KDE applications";
> +    homepage = "https://invent.kde.org/libraries/ktextaddons/";
> +    license = licenses.gpl2Plus;
> +    maintainers = [];

I'm hoping the PIM team picks it up, as it is a dependency of PIM stuff, but I can't make that call for them. CC @ttuegel @nyanloutre
