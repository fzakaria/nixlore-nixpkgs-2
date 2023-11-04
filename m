From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Physlock switch branch
Date: Sat, 04 Nov 2023 15:02:07 +0000
Message-ID: <170948.rc1382412893@nixpkgs.nixlore.dev>
In-Reply-To: <170948.patch.a369d0f23e82@nixpkgs.nixlore.dev>
References: <170948@nixpkgs.nixlore.dev> <170948.patch.a369d0f23e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170948#discussion_r1382412893
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/physlock.nix b/nixos/modules/services/security/physlock.nix
> @@ -49,6 +49,22 @@ in
> [...]
> +
> +      displayUser = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to display the currently logged in user when locked with physlock.
> +        '';
> +      };

you might actually want to do a changelog entry where you say that the module options where added and also mention that the upstream was changed to a fork because the original one was archived.
