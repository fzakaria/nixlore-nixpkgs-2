From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/greetd: Add greetd module
Date: Fri, 02 Apr 2021 18:14:35 +0000
Message-ID: <118294.rc606356493@nixpkgs.nixlore.dev>
In-Reply-To: <118294.rc606104738@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev> <118294.rc606104738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294#discussion_r606356493
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
> @@ -0,0 +1,104 @@
> [...]
> +in
> +{
> +  options.services.greetd = {
> +    enable = mkEnableOption "greetd";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.greetd;

Thanks for catching that! My own greetd-package was still active while testing the module.
