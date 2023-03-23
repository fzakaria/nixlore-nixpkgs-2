From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/esphome: init module
Date: Thu, 23 Mar 2023 13:42:34 +0000
Message-ID: <222617.rc1146219168@nixpkgs.nixlore.dev>
In-Reply-To: <222617.rc1146180590@nixpkgs.nixlore.dev>
References: <222617@nixpkgs.nixlore.dev> <222617.rc1146180590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222617#discussion_r1146219168
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -0,0 +1,153 @@
> [...]
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.esphome;
> +      defaultText = literalExpression "pkgs.esphome";
> +      description = mdDoc "The package to use for the esphome command.";
> +    };
> +
> +    enableUnixSocket = mkOption {

FYI, [services.mastodon.enableUnixSocket](https://search.nixos.org/options?channel=22.11&show=services.mastodon.enableUnixSocket&from=0&size=50&sort=relevance&type=packages&query=unixsocket) also disables TCP sockets using this option name.
