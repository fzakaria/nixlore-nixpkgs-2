From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Fri, 30 Apr 2021 12:24:45 +0000
Message-ID: <120940.rc623836041@nixpkgs.nixlore.dev>
In-Reply-To: <120940.patch.422f3a4ef34e@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.patch.422f3a4ef34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r623836041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -0,0 +1,167 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.self-deploy;
> +
> +  workingDirectory = "/var/lib/self-deploy";

Maybe ``/var/lib/nixos-self-deploy`` would be a better directory. Not sure though.
