From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opentracker: add overridable build flags
Date: Wed, 01 Mar 2023 10:14:13 +0000
Message-ID: <156795.rc1121466129@nixpkgs.nixlore.dev>
In-Reply-To: <156795.rc1119417373@nixpkgs.nixlore.dev>
References: <156795@nixpkgs.nixlore.dev> <156795.rc1119417373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156795#discussion_r1121466129
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
> @@ -1,20 +1,75 @@
> [...]
> +    FULLLOG_NETWORKS = fullLogNetwork;
> +    LOG_NUMWANT = logNumWant;
> +    MODEST_FULLSCRAPES = modestFullScrape;
> +    SPOT_WOODPECKER = spotWoodpecker;
> +    SYSLOGS = false;
> +    DEV_RANDOM = false;
> +    FULLSCRAPE = fullscrape;
> +  };

Maybe, but this way they are nicely handled by `.override`.
