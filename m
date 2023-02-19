From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overleaf: init at 4.2 & nixos/overleaf: init
Date: Sun, 19 Feb 2023 00:09:57 +0000
Message-ID: <216889.rc1111127823@nixpkgs.nixlore.dev>
In-Reply-To: <216889.patch.fdf5d705fea9@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev> <216889.patch.fdf5d705fea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889#discussion_r1111127823
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/overleaf.nix b/nixos/modules/services/web-apps/overleaf.nix
> @@ -0,0 +1,194 @@
> [...]
> +    mongoDB = mkOption {
> +      type = types.str;
> +      default = "mongodb";
> +      example = "ferretdb";
> +      description = mdDoc ''The type of MongoDB to enable. One of "mongodb", "ferretdb" or "none"'';
> +    };
> +
> +    texliveScheme = mkOption {

could we not just pass the proper texlive packages we exactly want? sounds easier than mandating using a certain path
