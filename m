From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wasabibackend: init 1.1.11.1
Date: Thu, 18 Jun 2020 12:24:13 +0000
Message-ID: <90884.rc442185731@nixpkgs.nixlore.dev>
In-Reply-To: <90884.patch.d07ba3e96281@nixpkgs.nixlore.dev>
References: <90884@nixpkgs.nixlore.dev> <90884.patch.d07ba3e96281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90884#discussion_r442185731
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wasabibackend.nix b/nixos/modules/services/networking/wasabibackend.nix
> @@ -0,0 +1,145 @@
> [...]
> +        default = "/var/lib/wasabibackend";
> +        description = "The data directory for the Wasabi backend node.";
> +      };
> +
> +			customConfigFile = mkOption {
> +				type = types.nullOr types.path;
> +				default = null;
> +				description = "Defines the path to a custom configuration file that is copied to the user's directory. Overrites any config options.";

Typo: overrides
