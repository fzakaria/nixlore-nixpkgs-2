From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pounce: init module
Date: Mon, 18 Nov 2024 13:40:19 +0000
Message-ID: <163862.rc1846605915@nixpkgs.nixlore.dev>
In-Reply-To: <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev> <163862.patch.73f40c4a81fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862#discussion_r1846605915
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
> @@ -0,0 +1,195 @@
> [...]
> +          The port on which Pounce listens.
> +        '';
> +      };
> +
> +      sslCa = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "~/.config/pounce/pouncecert.pem";

I don't think this example will work (types.path checks for / at start of string)
