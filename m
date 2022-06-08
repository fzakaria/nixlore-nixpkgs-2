From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Make example more detailed.
Date: Wed, 08 Jun 2022 14:08:27 +0000
Message-ID: <176903.rc892430996@nixpkgs.nixlore.dev>
In-Reply-To: <176903.patch.5683c6e03b4b@nixpkgs.nixlore.dev>
References: <176903@nixpkgs.nixlore.dev> <176903.patch.5683c6e03b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176903#discussion_r892430996
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -62,20 +62,70 @@ in {
> [...]
>          {
> -          domain = "https://bw.domain.tld:8443";
> -          signupsAllowed = true;
> -          rocketPort = 8222;
> -          rocketLog = "critical";
> +          enable = true;
> +          dbBackend = "sqlite";
> +          config = {

I think an example should only show a possible value for its own option, so here that would be only the attrset inside `config = { ... }`, without `enable`, `dbBackend` etc, which are documented where they're defined.
