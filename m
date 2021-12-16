From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rootless Docker service
Date: Thu, 16 Dec 2021 23:39:51 +0000
Message-ID: <150774.rc770994945@nixpkgs.nixlore.dev>
In-Reply-To: <150774.rc770986820@nixpkgs.nixlore.dev>
References: <150774@nixpkgs.nixlore.dev> <150774.rc770986820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150774#discussion_r770994945
X-GitHub-Login: abbradar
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

Indeed, this way looks better. Given that the other PR seems almost ready, let's wait for it to land; then I can reuse the code.
