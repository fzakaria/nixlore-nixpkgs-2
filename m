From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add lotide, hitide and service definitions for both
Date: Fri, 25 Dec 2020 09:42:57 +0000
Message-ID: <107505.rc548845077@nixpkgs.nixlore.dev>
In-Reply-To: <107505.rc548539342@nixpkgs.nixlore.dev>
References: <107505@nixpkgs.nixlore.dev> <107505.rc548539342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107505#discussion_r548845077
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hitide.nix b/nixos/modules/services/web-apps/hitide.nix
> @@ -0,0 +1,53 @@
> [...]
> +      default = 4333;
> +      type = types.int;
> +      description = "Port number to bind to";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.hitide = {

Not sure whether they would accept such patches upstream, but I will see what I can do and then report back here.
