From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Tue, 18 May 2021 02:37:22 +0000
Message-ID: <120010.rc633993405@nixpkgs.nixlore.dev>
In-Reply-To: <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r633993405
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,479 @@
> [...]
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.sozu;
> +      description = "Sozu package to use.";
> +    };
> +
> +    configFile = mkOption {

Are there configurations which aren't possible with `settings`, or is this for convenience to hand write your own config?
