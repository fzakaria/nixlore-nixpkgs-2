From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-tuna: init at 1.9.6
Date: Wed, 14 Jun 2023 20:02:20 +0000
Message-ID: <237813.rc1230103662@nixpkgs.nixlore.dev>
In-Reply-To: <237813.patch.35881fdd9de7@nixpkgs.nixlore.dev>
References: <237813@nixpkgs.nixlore.dev> <237813.patch.35881fdd9de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237813#discussion_r1230103662
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
> @@ -57,4 +57,6 @@
>    obs-websocket = qt6Packages.callPackage ./obs-websocket.nix { }; # Websocket 4.x compatibility for OBS Studio 28+
>  
>    wlrobs = callPackage ./wlrobs.nix { };
> +
> +  obs-tuna = qt6Packages.callPackage ./obs-tuna { };

Please respect alphabetical order.
