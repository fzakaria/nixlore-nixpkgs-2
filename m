From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: add `package` option
Date: Mon, 14 Aug 2023 08:19:15 +0000
Message-ID: <248390.rc1293144249@nixpkgs.nixlore.dev>
In-Reply-To: <248390.rc1290808459@nixpkgs.nixlore.dev>
References: <248390@nixpkgs.nixlore.dev> <248390.rc1290808459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248390#discussion_r1293144249
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -301,13 +310,13 @@ in {
>        };
>  
>        serviceConfig = {
> -        ExecStart = "${pkgs.picom}/bin/picom --config ${configFile}";
> +        ExecStart = "${cfg.package}/bin/picom --config ${configFile}";

https://github.com/NixOS/nixpkgs/commit/2ed62c15fb34c25f578c5078656046e3f42de2b5
