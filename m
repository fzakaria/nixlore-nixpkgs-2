From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Tue, 07 Dec 2021 07:27:17 +0000
Message-ID: <148959.rc763703868@nixpkgs.nixlore.dev>
In-Reply-To: <148959.rc763145093@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.rc763145093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r763703868
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +        '';
> +      };
> +
> +      favicon = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        description = ''
> +          Path to custom favicon PNG image. This will be added to the page <HEAD> sections.

thank you!
