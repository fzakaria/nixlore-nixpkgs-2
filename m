From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Fri, 23 Apr 2021 06:06:32 +0000
Message-ID: <104457.rc618959575@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc616148521@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc616148521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r618959575
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,569 @@
> [...]
> +            StateDirectoryMode = "0750";
> +          };
> +        };
> +      })
> +    ];
> +    environment.systemPackages = with pkgs; [ cfg.package ];
> +  };
> +  meta.maintainers = with lib.maintainers; [ julm ];

Done
