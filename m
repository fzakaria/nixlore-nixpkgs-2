From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fprintd: add TOD support
Date: Thu, 01 Apr 2021 05:06:01 +0000
Message-ID: <117928.rc605377785@nixpkgs.nixlore.dev>
In-Reply-To: <117928.rc605217486@nixpkgs.nixlore.dev>
References: <117928@nixpkgs.nixlore.dev> <117928.rc605217486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117928#discussion_r605377785
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -27,27 +28,56 @@ in
> [...]
> +            default = pkgs.libfprint-2-tod1-goodix;
> +            defaultText = "pkgs.libfprint-2-tod1-goodix";
> +            description = ''
> +              Touch OEM Drivers (TOD) package to use.
> +            '';
> +          };
> +
> +          path = mkOption {

I have no answer for this, that's why I left the ability to specify the path. It seems for me the only reasonable solution in case someone wants to use their custom pkgs
