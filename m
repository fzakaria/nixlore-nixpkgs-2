From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sun, 31 Jan 2021 01:58:47 +0000
Message-ID: <109393.rc567350894@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563158002@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563158002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r567350894
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,76 @@
> [...]
> +    users.users.bee-clef = {
> +      group = "bee-clef";
> +      description = "clef daemon user for Ethereum Swarm Bee";
> +      home = cfg.data-dir;
> +      isSystemUser = true;
> +    };
> +
> +    users.groups.bee-clef = {};

Specifically what issues are you having?
