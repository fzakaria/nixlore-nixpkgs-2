From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homepage-dashboard: init at 0.6.21
Date: Wed, 12 Jul 2023 20:18:16 +0000
Message-ID: <243094.rc1261682837@nixpkgs.nixlore.dev>
In-Reply-To: <243094.rc1261546972@nixpkgs.nixlore.dev>
References: <243094@nixpkgs.nixlore.dev> <243094.rc1261546972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243094#discussion_r1261682837
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage.nix b/nixos/modules/services/misc/homepage.nix
> @@ -0,0 +1,47 @@
> [...]
> +        PORT = "8082";
> +      };
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;
> +        StateDirectory = "homepage";
> +        ExecStart = "${pkgs.homepage}/bin/homepage";

done!
