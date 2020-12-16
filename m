From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextdns: add package override option
Date: Wed, 16 Dec 2020 09:47:18 +0000
Message-ID: <107005.rc544156162@nixpkgs.nixlore.dev>
In-Reply-To: <107005.patch.66b0655105dc@nixpkgs.nixlore.dev>
References: <107005@nixpkgs.nixlore.dev> <107005.patch.66b0655105dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107005#discussion_r544156162
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextdns.nix b/nixos/modules/services/networking/nextdns.nix
> @@ -12,6 +12,13 @@ in {
>          default = false;
>          description = "Whether to enable the NextDNS DNS/53 to DoH Proxy service.";
>        };
> +      package = mkOption {
> +        default = pkgs.nextdns;
> +        defaultText = "pkgs.nextdns";
> +        example = "pkgs.nextdns";

This isn't a good example - it is the default. Please provide an example that's different than the default.
