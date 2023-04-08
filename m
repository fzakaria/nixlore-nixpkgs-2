From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipu6 hardware module
Date: Sat, 08 Apr 2023 19:43:18 +0000
Message-ID: <225292.rc1161150302@nixpkgs.nixlore.dev>
In-Reply-To: <225292.rc1161150059@nixpkgs.nixlore.dev>
References: <225292@nixpkgs.nixlore.dev> <225292.rc1161150059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225292#discussion_r1161150302
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
> @@ -0,0 +1,196 @@
> [...]
> +          default = 1280;
> +          description = lib.mdDoc ''
> +            The width to read from input-stream.
> +          '';
> +        };
> +
> +        height = mkOption {
> +          type = types.int;

done
