From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Fri, 17 Feb 2023 19:44:34 +0000
Message-ID: <215222.rc1110279031@nixpkgs.nixlore.dev>
In-Reply-To: <215222.rc1103909178@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev> <215222.rc1103909178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#discussion_r1110279031
X-GitHub-Login: SuperSandro2000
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

There was a magic ipv6 address which makes programs listen on both ipv4 and ipv6 address. I think it was ::1 or just ::.
