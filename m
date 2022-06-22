From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: convert simple settings to freeform settings
Date: Wed, 22 Jun 2022 21:02:28 +0000
Message-ID: <173669.rc904224147@nixpkgs.nixlore.dev>
In-Reply-To: <173669.patch.ffbccb20bd90@nixpkgs.nixlore.dev>
References: <173669@nixpkgs.nixlore.dev> <173669.patch.ffbccb20bd90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173669#discussion_r904224147
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -330,6 +286,68 @@ in
> [...]
> +                  is <literal>true</literal> as the first registered user will be the administrator if
> +                  no install wizard is used.
> +                '';
> +              };
> +            };
> +
> +            session = {
> +              cookieSecure = mkOption {

Same here.
