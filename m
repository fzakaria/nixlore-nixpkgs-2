From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thinkfan: rewrite for 1.2 update
Date: Fri, 05 Feb 2021 22:27:11 +0000
Message-ID: <111624.rc571284582@nixpkgs.nixlore.dev>
In-Reply-To: <111624.rc571138816@nixpkgs.nixlore.dev>
References: <111624@nixpkgs.nixlore.dev> <111624.rc571138816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111624#discussion_r571284582
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thinkfan.nix b/nixos/modules/services/hardware/thinkfan.nix
> @@ -5,49 +5,80 @@ with lib;
> [...]
> +          A list of values to be added to the temperature of each sensor,
> +          can be used to equalize small discrepancies in temperature ratings.
> +        '';
> +      };
> +    };
> +  };
> +
> +  # removes NixOS special and unused attributes

oh I thought that type and query where special attributes added by the module system. But that was before I saw query is an addition of this module.
