From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Sat, 06 Feb 2021 16:25:24 +0000
Message-ID: <111951.rc571454503@nixpkgs.nixlore.dev>
In-Reply-To: <111951.patch.064b446fc0c7@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev> <111951.patch.064b446fc0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#discussion_r571454503
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
> @@ -0,0 +1,95 @@
> [...]
> +      done
> +
> +      ln -s ${configFile} $out/.q3a/baseq3/nix.cfg
> +  '';
> +in {
> +  options = {
> +    services.quake3-server = {
> +      enable = mkEnableOption "Enable the Quake 3 dedicated server";

"Enable" is redundant text here. See https://github.com/NixOS/nixpkgs/blob/6969ad40209dbe2f428a8d2d61892b7b445077ec/lib/options.nix#L97.
