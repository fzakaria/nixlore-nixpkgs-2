From: "vsharathchandra" <vsharathchandra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Wed, 13 Mar 2024 15:52:07 +0000
Message-ID: <219942.rc1523523504@nixpkgs.nixlore.dev>
In-Reply-To: <219942.rc1520271713@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.rc1520271713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1523523504
X-GitHub-Login: vsharathchandra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,231 @@
> [...]
> +      '';
> +      example = {
> +        "druid.plainTextPort" = "8082";
> +        "druid.service" = "servicename";
> +      };
> +    };
> +    jdk = mkPackageOptionMD pkgs "JDK" {
> +      default = [ "jdk8_headless" ];

fixed
