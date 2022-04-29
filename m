From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Fri, 29 Apr 2022 12:26:37 +0000
Message-ID: <158793.rc861753358@nixpkgs.nixlore.dev>
In-Reply-To: <158793.r957657542@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.r957657542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r861753358
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,68 @@
> [...]
> +{
> +  meta = {
> +    maintainers = [ "cidkid" ];
> +  };
> +
> +  options = {
> +    services.keyd = {
> +      enable = mkOption {

Please use ` enable = mkEnableOption "keyd daemon for remapping keys";`
