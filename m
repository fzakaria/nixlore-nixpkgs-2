From: "gin66" <gin66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Thu, 20 Jan 2022 21:13:28 +0000
Message-ID: <155149.rc789154557@nixpkgs.nixlore.dev>
In-Reply-To: <155149.rc788148111@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev> <155149.rc788148111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#discussion_r789154557
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-netmanager.nix b/nixos/modules/services/networking/wg-netmanager.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cfg = config.services.wg-netmanager;
> +in
> +{
> +
> +  options = {
> +    services.wg-netmanager = {
> +      enable = mkEnableOption "Wireguard network manager";
> +      package = mkOption {

Actually I have no clue, what this all means. I have just copy-and-paste'd it together. Hope the latest patch is OK
