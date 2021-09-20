From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nesthub: init at 1.2.0
Date: Mon, 20 Sep 2021 04:03:38 +0000
Message-ID: <138592.rc711865077@nixpkgs.nixlore.dev>
In-Reply-To: <138592.patch.64664c9658c1@nixpkgs.nixlore.dev>
References: <138592@nixpkgs.nixlore.dev> <138592.patch.64664c9658c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138592#discussion_r711865077
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nesthub.nix b/nixos/modules/services/misc/nesthub.nix
> @@ -0,0 +1,34 @@
> [...]
> +        default = false;
> +        description = "Whether to enable the Nesthub service.";
> +      };
> +      configPath = mkOption {
> +        type = types.str;
> +        default = "/var/lib/nesthub/config.json";
> +        description = "Path to the config file.";
> +      };

I don't know what nesthub is, nor how it works - but is the user expected to write their own config file to that path, or does nesthub generate one and place it there? (you have to configure it through the application)
