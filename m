From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Fri, 07 May 2021 06:00:54 +0000
Message-ID: <121895.rc627948278@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627753661@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627753661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627948278
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,112 @@
> [...]
> +      default = false;
> +      description = "Whether to open the local ports in the firewall.";
> +      type = types.bool;
> +    };
> +
> +  };
> +
> +  config = mkIf (cfg.tunnels != {}) {

Good catch, it was a attrset in my first draft and I forgot to change the test. Thanks!
