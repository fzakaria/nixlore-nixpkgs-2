From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teck-programmer: init at 1.1.1
Date: Sun, 18 Apr 2021 00:30:17 +0000
Message-ID: <118228.rc615321255@nixpkgs.nixlore.dev>
In-Reply-To: <118228.r638283600@nixpkgs.nixlore.dev>
References: <118228@nixpkgs.nixlore.dev> <118228.r638283600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118228#discussion_r615321255
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/teck-programmer.nix b/nixos/modules/programs/teck-programmer.nix
> @@ -0,0 +1,28 @@
> [...]
> +{
> +  options.programs.teck-programmer = {
> +    enable = mkEnableOption "user access to TECK keyboard firmware";
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.teck-programmer;
> +      description = "the teck-programmer package";
> +    };

Is there any other option? Do we need this?
