From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: fix ldap integration
Date: Sat, 24 Oct 2020 13:53:36 +0000
Message-ID: <101553.rc511462697@nixpkgs.nixlore.dev>
In-Reply-To: <101553.rc511459841@nixpkgs.nixlore.dev>
References: <101553@nixpkgs.nixlore.dev> <101553.rc511459841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101553#discussion_r511462697
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -551,7 +551,7 @@ in {
>              priority = 900;
>              extraConfig = if major < 20
>                then "rewrite ^ /index.php;"
> -              else "try_files $uri $uri/ /index.php$request_uri;";
> +              else "try_files $uri/ /index.php$request_uri;";

More info here: https://github.com/nextcloud/documentation/pull/5284
