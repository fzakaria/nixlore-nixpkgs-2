From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:01:24 +0000
Message-ID: <163582.rc824853868@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.96aad972429b@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.96aad972429b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824853868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/upower-notify/default.nix b/pkgs/tools/misc/upower-notify/default.nix
> @@ -8,16 +8,20 @@
> [...]
> +    rev = "14c581e683a7e90ec9fa6d409413c16599a5323c";
>      sha256 = "16zlvn53p9m10ph8n9gps51fkkvl6sf4afdzni6azk05j0ng49jw";
>    };
>  
>    goDeps = ./deps.nix;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/omeid/upower-notify";

We should also set the other meta things.
