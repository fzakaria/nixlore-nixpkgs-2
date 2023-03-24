From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 24 Mar 2023 19:05:35 +0000
Message-ID: <180469.rc1147962955@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1147762473@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1147762473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1147962955
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1212,6 +1212,7 @@
>    ./services/web-apps/zabbix.nix
>    ./services/web-servers/agate.nix
>    ./services/web-servers/apache-httpd/default.nix
> +  ./services/web-servers/authelia.nix

It responds to http requests, it also has a web ui.

I can move it under security if you want, but `web-apps` (like keycloak) sounds bad
