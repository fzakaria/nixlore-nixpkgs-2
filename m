From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Sat, 15 May 2021 12:18:37 +0000
Message-ID: <120010.rc632940910@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc629263280@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc629263280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r632940910
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,303 @@
> [...]
> +    ];
> +
> +    users.users.sozu = {
> +      description = "Sozu Daemon User";
> +      isSystemUser = true;
> +    };
> +
> +    systemd.services.sozu = {

I fixed this issue in #122658. You should do the same thing here. I think we can get zero downtime updates with this software on NixOS.
