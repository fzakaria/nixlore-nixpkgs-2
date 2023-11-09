From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: use custom git
Date: Thu, 09 Nov 2023 17:41:17 +0000
Message-ID: <254217.rc1388359815@nixpkgs.nixlore.dev>
In-Reply-To: <254217.patch.79a9ef3f2630@nixpkgs.nixlore.dev>
References: <254217@nixpkgs.nixlore.dev> <254217.patch.79a9ef3f2630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254217#discussion_r1388359815
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -1130,7 +1131,7 @@ in {
>        }
>      ];
>  
> -    environment.systemPackages = [ pkgs.git gitlab-rake gitlab-rails cfg.packages.gitlab-shell ];
> +    environment.systemPackages = [ git gitlab-rake gitlab-rails cfg.packages.gitlab-shell ];

I would rather pass the `git` package to the individual services.
