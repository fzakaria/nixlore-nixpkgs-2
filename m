From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mediawiki: make apache2 optional
Date: Sun, 30 Apr 2023 07:09:59 +0000
Message-ID: <227990.rc1181177716@nixpkgs.nixlore.dev>
In-Reply-To: <227990.patch.077e950f7a6b@nixpkgs.nixlore.dev>
References: <227990@nixpkgs.nixlore.dev> <227990.patch.077e950f7a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227990#discussion_r1181177716
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -241,6 +285,12 @@ in
>          '';
>        };
>  
> +      webserver = mkOption {
> +        type = types.enum [ "apache" "none" ];

Inconsistent use of `apache` and `httpd` throughout the module.
