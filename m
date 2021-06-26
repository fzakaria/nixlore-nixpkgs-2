From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: init
Date: Sat, 26 Jun 2021 18:58:31 +0000
Message-ID: <128189.rc659211993@nixpkgs.nixlore.dev>
In-Reply-To: <128189.rc659205715@nixpkgs.nixlore.dev>
References: <128189@nixpkgs.nixlore.dev> <128189.rc659205715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128189#discussion_r659211993
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  ### Interface
> +
> +  options = {
> +    services.nats = {
> +      enable = mkEnableOption "NATS messaging system";
> +
> +      package = mkOption {

No, there isn't. Personally I always like the availability of a `package` option so i'm able to pin a specific package version. But now that I write this, just realized that this can be done via an overlay as well :sweat_smile:
