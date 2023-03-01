From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Wed, 01 Mar 2023 15:34:41 +0000
Message-ID: <208363.rc1121927556@nixpkgs.nixlore.dev>
In-Reply-To: <208363.rc1118149443@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev> <208363.rc1118149443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#discussion_r1121927556
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -58,6 +58,17 @@ in
>  
>    options = {
>  
> +    security.loginDefs.extraConfig = mkOption {
> +      default = "";
> +      type = types.lines;

ok, not ini I wrote a custom toKeyValue generator to reflect the login.defs config spec.
