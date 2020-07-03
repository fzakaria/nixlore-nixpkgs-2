From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-monokai: init at 2020-06-17
Date: Fri, 03 Jul 2020 23:40:48 +0000
Message-ID: <92237.rc449720025@nixpkgs.nixlore.dev>
In-Reply-To: <92237.patch.ae020c62b2d4@nixpkgs.nixlore.dev>
References: <92237@nixpkgs.nixlore.dev> <92237.patch.ae020c62b2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92237#discussion_r449720025
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -3997,6 +3997,18 @@ let
> [...]
> +    src = fetchFromGitHub {
> +      owner = "mtikekar";
> +      repo = "vim-bsv";
> +      rev = "dc775cb06891dd0923b5e2a882f5dcee6451540a";
> +      sha256 = "18wsbvypi62nwgcazw2m47d6k8ymlv1zwabs2gwl931n710ldkfc";
> +    };
> +    meta.homepage = "https://github.com/mtikekar/vim-bsv/";
> +  };

this addition looks accidental
