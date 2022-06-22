From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: convert simple settings to freeform settings
Date: Wed, 22 Jun 2022 21:02:17 +0000
Message-ID: <173669.rc904224019@nixpkgs.nixlore.dev>
In-Reply-To: <173669.patch.ffbccb20bd90@nixpkgs.nixlore.dev>
References: <173669@nixpkgs.nixlore.dev> <173669.patch.ffbccb20bd90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173669#discussion_r904224019
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -330,6 +286,68 @@ in
> [...]
> +                  The option is required to configure a service when the external visible port
> +                  differs from the local listening port i.e. if port forwarding is used.
> +                '';
> +              };
> +            };
> +
> +            service = {
> +              disableRegistration = mkEnableOption "the registration lock" // {

Need to change to all uppercase, underscore, etc...
