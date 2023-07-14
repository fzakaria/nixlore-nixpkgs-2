From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add options for package
Date: Fri, 14 Jul 2023 11:52:14 +0000
Message-ID: <242036.rc1263646518@nixpkgs.nixlore.dev>
In-Reply-To: <242036.patch.b853c706613e@nixpkgs.nixlore.dev>
References: <242036@nixpkgs.nixlore.dev> <242036.patch.b853c706613e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242036#discussion_r1263646518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -29,7 +31,7 @@ in
>          Type = "simple";
>          DynamicUser = true;
>          StateDirectory = "prowlarr";
> -        ExecStart = "${pkgs.prowlarr}/bin/Prowlarr -nobrowser -data=/var/lib/prowlarr";
> +        ExecStart = "${cfg.package}/bin/Prowlarr -nobrowser -data=/var/lib/prowlarr";

nit: this could use lib.getExe
