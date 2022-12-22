From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 22 Dec 2022 01:09:12 +0000
Message-ID: <201562.rc1054989834@nixpkgs.nixlore.dev>
In-Reply-To: <201562.r1226974059@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.r1226974059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1054989834
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/flags.nix b/nixos/modules/services/monitoring/osquery/flags.nix
> @@ -0,0 +1,16 @@
> +{ cfg, lib, pkgs }:
> +
> +with builtins;

is there a good reason to have a separate file for this? I think it can be inlined to be honest, we have larger NixOS modules than this :P
