From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Mon, 28 Dec 2020 23:41:52 +0000
Message-ID: <107836.rc549519524@nixpkgs.nixlore.dev>
In-Reply-To: <107836.rc549502703@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.rc549502703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r549519524
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26537,6 +26537,16 @@ in
>  
>    latte-dock = libsForQt5.callPackage ../applications/misc/latte-dock { };
>  
> +  nemo-qml-plugin-dbus = libsForQt5.callPackage ../development/libraries/nemo-qml-plugin-dbus { };
> +
> +  mapbox-gl-native = libsForQt5.callPackage ../development/libraries/mapbox-gl-native { };
> +
> +  mapbox-gl-qml = libsForQt5.callPackage ../development/libraries/mapbox-gl-qml { };

Done!
