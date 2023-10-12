From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] plasma5Packages.itinerary: init
Date: Thu, 12 Oct 2023 11:37:21 +0000
Message-ID: <259436.rc1356686918@nixpkgs.nixlore.dev>
In-Reply-To: <259436.rc1356397558@nixpkgs.nixlore.dev>
References: <259436@nixpkgs.nixlore.dev> <259436.rc1356397558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259436#discussion_r1356686918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/itinerary.nix b/pkgs/applications/kde/itinerary.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +mkDerivation {
> +  pname = "itinerary";
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [
> +    extra-cmake-modules
> +    shared-mime-info # for update-mime-database

There is no direct usage of it but I am not sure if KDE is not using it somewhere in their cmake structure since I am not familiar with their infrastructure
