From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Mon, 19 Apr 2021 12:34:59 +0000
Message-ID: <113185.rc615807725@nixpkgs.nixlore.dev>
In-Reply-To: <113185.patch.1c5bdf76e978@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.patch.1c5bdf76e978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r615807725
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/libreddit.nix b/nixos/modules/services/misc/libreddit.nix
> @@ -0,0 +1,66 @@
> [...]
> +        default = false;
> +        description = "Open ports in the firewall for the libreddit web interface";
> +      };
> +
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {

Were you planning on putting this behind a reverse proxy? If not I would suggest mentioning somewhere that the sysadmin will need to configure this themselves.
