From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/gitea: add cache option
Date: Mon, 10 May 2021 08:08:42 +0000
Message-ID: <108848.rc629131613@nixpkgs.nixlore.dev>
In-Reply-To: <108848.patch.f7be0e2a80e0@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev> <108848.patch.f7be0e2a80e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848#discussion_r629131613
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -42,6 +47,81 @@ in
> [...]
> +                  };
> +                };
> +              }));
> +              default = [ { } ];
> +          };
> +        };
> +        memory = {
> +          enable = mkEnableOption "Enable the built-in memory cache";

Maybe add a note saying that this is the default and that it is enabled by default.
