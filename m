From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox-syncserver: init
Date: Thu, 11 Aug 2022 20:09:14 +0000
Message-ID: <176835.rc943893952@nixpkgs.nixlore.dev>
In-Reply-To: <176835.rc943852037@nixpkgs.nixlore.dev>
References: <176835@nixpkgs.nixlore.dev> <176835.rc943852037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176835#discussion_r943893952
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -0,0 +1,339 @@
> [...]
> +              '';
> +            };
> +          };
> +        };
> +        default = { };
> +        description = ''
> +          Settings for the sync server. These take priority over values computed
> +          from NixOS options.

we can only link to source files, the mozilla docs are woefully incomplete (and say to just read the source files)
