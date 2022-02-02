From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Wed, 02 Feb 2022 11:35:10 +0000
Message-ID: <157693.rc797516476@nixpkgs.nixlore.dev>
In-Reply-To: <157693.rc796981404@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.rc796981404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r797516476
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,217 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +
> +    networking.firewall.allowedTCPPorts = [
> +      config.services.zammad.port
> +      config.services.zammad.websocketPort
> +    ];
> +
> +    users.users.zammad = {

I'm not sure what you mean by this. Why do they not have to be created? They're being used in the service.
