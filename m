From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pinnwand: init; steck: init at 0.5.0; nixos/tests/pinnwand: init
Date: Thu, 06 Aug 2020 10:59:01 +0000
Message-ID: <89444.rc466332759@nixpkgs.nixlore.dev>
In-Reply-To: <89444.rc451373067@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev> <89444.rc451373067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444#discussion_r466332759
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pinnwand.nix b/nixos/modules/services/misc/pinnwand.nix
> @@ -0,0 +1,62 @@
> [...]
> +        footer = ''
> +          View source code <//github.com/supakeen/pinnwand>, the removal </removal> or expiry </expiry> stories, or read the about </about> page.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {

Indeed the intention is for this service to be reverse proxied. Where would be a good place to mention that?
