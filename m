From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lifecycled: init at 3.1.0, nixos/lifecycled: init
Date: Wed, 03 Mar 2021 19:09:54 +0000
Message-ID: <114872.rc586705388@nixpkgs.nixlore.dev>
In-Reply-To: <114872.patch.2a28a4fc5555@nixpkgs.nixlore.dev>
References: <114872@nixpkgs.nixlore.dev> <114872.patch.2a28a4fc5555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114872#discussion_r586705388
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lifecycled.nix b/nixos/modules/services/misc/lifecycled.nix
> @@ -0,0 +1,164 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Enable debugging information.
> +        '';
> +      };
> +
> +      # XXX: Can be removed if / when

This was the only change in the recent force-push.
