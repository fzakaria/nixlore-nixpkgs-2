From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Tue, 18 Aug 2020 15:28:56 +0000
Message-ID: <92621.rc472285298@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc459124070@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc459124070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r472285298
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +  cfg = config.services.navidrome;
> +  configFile = "/etc/navidrome/settings.json";
> +  dataFolder = "/var/lib/navidrome";
> +in {
> +  options = {
> +
> +    services.navidrome = {
> +      enable = mkEnableOption "Enable Navidrome music server and streamer";

I read the nixpkgs manual but I can't understand this usage, could you elaborate, please?
