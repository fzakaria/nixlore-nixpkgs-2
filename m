From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mattermost: Clean up, modernize, support MySQL, support mmctl, and support plugin building
Date: Mon, 11 Nov 2024 05:00:41 +0000
Message-ID: <208181.rc1835960706@nixpkgs.nixlore.dev>
In-Reply-To: <208181.patch.be25f66a9f46@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev> <208181.patch.be25f66a9f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181#discussion_r1835960706
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -1,88 +1,135 @@
> [...]
> +        '';
> +      }
> +    );
>  
> -  # Makes nix-update-script pick up the fetchurl for the webapp.
> -  # https://github.com/Mic92/nix-update/blob/1.3.1/nix_update/eval.py#L179
> -  offlineCache = webapp;
> +    webapp = fetchurl {

Coming for this next...
