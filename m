From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Fri, 17 Feb 2023 14:58:38 +0000
Message-ID: <215222.rc1109930992@nixpkgs.nixlore.dev>
In-Reply-To: <215222.rc1103909178@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev> <215222.rc1103909178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#discussion_r1109930992
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/imaginary.nix b/nixos/modules/services/networking/imaginary.nix
> @@ -0,0 +1,110 @@
> [...]
> +  cfg = config.services.imaginary;
> +in {
> +  options.services.imaginary = {
> +    enable = mkEnableOption (mdDoc "imaginary image processing microservice");
> +
> +    address = mkOption {
> +      type = types.str;
> +      default = "";

We can but what's the argument for one rather than the other?
