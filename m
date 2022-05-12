From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Thu, 12 May 2022 02:17:49 +0000
Message-ID: <158793.rc870891929@nixpkgs.nixlore.dev>
In-Reply-To: <158793.rc870108104@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.rc870108104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r870891929
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,66 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    users.groups.keyd = {
> +      gid = 994;

We have a community rfc stating not to use `uid` and `gid` unless explicitly necessary. So see if you can remember or not.
