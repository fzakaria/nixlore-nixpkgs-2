From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Make example more detailed.
Date: Wed, 08 Jun 2022 15:04:39 +0000
Message-ID: <176903.rc892503295@nixpkgs.nixlore.dev>
In-Reply-To: <176903.rc892430996@nixpkgs.nixlore.dev>
References: <176903@nixpkgs.nixlore.dev> <176903.rc892430996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176903#discussion_r892503295
X-GitHub-Login: nh2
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

You are right. Fixed.
