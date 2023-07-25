From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Tue, 25 Jul 2023 04:41:37 +0000
Message-ID: <245184.rc1272990361@nixpkgs.nixlore.dev>
In-Reply-To: <245184.rc1272526831@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.rc1272526831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1272990361
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,113 @@
> [...]
> +            --metadata ${cfg.metadataDir} \
> +            --config ${cfg.configDir}
> +        '';
> +      };
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ dit7ya ];

Sure
