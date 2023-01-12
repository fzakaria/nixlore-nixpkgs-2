From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Thu, 12 Jan 2023 18:26:11 +0000
Message-ID: <208712.rc1068474412@nixpkgs.nixlore.dev>
In-Reply-To: <208712.rc1064216175@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.rc1064216175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1068474412
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -0,0 +1,395 @@
> [...]
> +      '';
> +    };
> +    virtualHost = mkOption {
> +      type = nullOr str;
> +      default = "localhost";
> +      description = mdDoc ''
> +        Name of the nginx virtualhost to use and setup. If null, do not setup any virtualhost,
> +        Nginx must be set up separately.

I've updated the docs to reflect what other modules are doing.
