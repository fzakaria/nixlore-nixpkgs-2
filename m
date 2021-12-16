From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rootless Docker service
Date: Thu, 16 Dec 2021 23:18:58 +0000
Message-ID: <150774.rc770986820@nixpkgs.nixlore.dev>
In-Reply-To: <150774.patch.ab64310a5e55@nixpkgs.nixlore.dev>
References: <150774@nixpkgs.nixlore.dev> <150774.patch.ab64310a5e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150774#discussion_r770986820
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-rootless.nix b/nixos/modules/virtualisation/docker-rootless.nix
> @@ -0,0 +1,92 @@
> [...]
> +      default = false;
> +      description = ''
> +        Point <command>DOCKER_HOST</command> to rootless Docker instance for
> +        normal users by default.
> +      '';
> +    };
> +
> +    extraOptions = mkOption {

This is not the best way to do it. See https://github.com/NixOS/nixpkgs/pull/141549
