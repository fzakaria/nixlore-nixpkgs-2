From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mediawiki: make apache2 optional
Date: Sun, 30 Apr 2023 15:59:32 +0000
Message-ID: <227990.rc1181255097@nixpkgs.nixlore.dev>
In-Reply-To: <227990.rc1181177716@nixpkgs.nixlore.dev>
References: <227990@nixpkgs.nixlore.dev> <227990.rc1181177716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227990#discussion_r1181255097
X-GitHub-Login: Mic92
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

Well what do you prefer? For the nixos options we use httpd in nixpkgs. However when specifying a web server name it's apache
