From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: allow overriding yarnSha256
Date: Tue, 15 Nov 2022 10:28:58 +0000
Message-ID: <174202.rc1022614633@nixpkgs.nixlore.dev>
In-Reply-To: <174202.patch.faf272160449@nixpkgs.nixlore.dev>
References: <174202@nixpkgs.nixlore.dev> <174202.patch.faf272160449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174202#discussion_r1022614633
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -418,6 +418,14 @@ in {
>          '';
>        };
>  
> +      extraSecrets = lib.mkOption {
> +        type = lib.types.attrs;
> +        default = {};
> +        description = ''
> +          Files containing extra secret environment variables to pass to all mastodon services.

From your code I'm inferring that the name of the file must be the name of the environment variable? Can you expand on that here in the description?
