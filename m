From: "Jakobu5" <Jakobu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grocy: add new option to configure http security headers
Date: Wed, 27 Jan 2021 09:34:43 +0000
Message-ID: <110860.rc565157374@nixpkgs.nixlore.dev>
In-Reply-To: <110860.rc564704006@nixpkgs.nixlore.dev>
References: <110860@nixpkgs.nixlore.dev> <110860.rc564704006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110860#discussion_r565157374
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -24,6 +24,19 @@ in {
>        '';
>      };
>  
> +    nginx.securityHeaders = mkOption {
> +      type = types.str;

Changed in c84a3081f905e125cd765786d1c89b725b30554d.
