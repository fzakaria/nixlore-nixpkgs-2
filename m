From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 15 Apr 2021 02:52:59 +0000
Message-ID: <113244.rc613721709@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc610507932@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc610507932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r613721709
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
> @@ -0,0 +1,222 @@
> [...]
> +      '';
> +    };
> +
> +    port = mkOption {
> +      type = types.port;
> +      default = 5002;
> +      description = ''
> +        Port to run the "builds" module on.

thanks...adding to latest push
