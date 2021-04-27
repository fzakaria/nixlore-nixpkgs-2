From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init duckling service
Date: Tue, 27 Apr 2021 01:25:18 +0000
Message-ID: <119672.rc620769405@nixpkgs.nixlore.dev>
In-Reply-To: <119672.rc615243612@nixpkgs.nixlore.dev>
References: <119672@nixpkgs.nixlore.dev> <119672.rc615243612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119672#discussion_r620769405
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckling.nix b/nixos/modules/services/misc/duckling.nix
> @@ -0,0 +1,64 @@
> [...]
> +        type = types.path;
> +        default = "/var/lib/duckling";
> +        description = ''
> +          Directory to store duckling's logs.
> +        '';
> +      };
> +
> +      package = mkOption {

This is what `overlays` are for.
