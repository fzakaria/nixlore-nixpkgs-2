From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fishnet: init
Date: Tue, 07 Oct 2025 11:14:03 +0000
Message-ID: <209181.rc2410273844@nixpkgs.nixlore.dev>
In-Reply-To: <209181.patch.280d14369c26@nixpkgs.nixlore.dev>
References: <209181@nixpkgs.nixlore.dev> <209181.patch.280d14369c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209181#discussion_r2410273844
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fishnet.nix b/nixos/modules/services/misc/fishnet.nix
> @@ -0,0 +1,141 @@
> [...]
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = types.submodule {
> +        freeformType = format.type;
> +
> +        options.Fishnet = {

Running `fishnet configure` seems to output all-lowercase options, if the config is case insensitive I'd probably document everything either in all lowercase (to match upstream) or in camelCase (to match most other NixOS options).
