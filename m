From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/manual: fix 22.05 release notes and to manual
Date: Thu, 24 Feb 2022 16:21:32 +0000
Message-ID: <161679.rc814048526@nixpkgs.nixlore.dev>
In-Reply-To: <161679.patch.76774c43528b@nixpkgs.nixlore.dev>
References: <161679@nixpkgs.nixlore.dev> <161679.patch.76774c43528b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161679#discussion_r814048526
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -1,7 +1,7 @@
>  { config, lib, pkgs, ... }:
>  
>  {
> -  options.services.tetrd.enable = lib.mkEnableOption pkgs.tetrd.meta.description;
> +  options.services.tetrd.enable = lib.mkEnableOption "tetrd";

If we wanted to keep that we'd need to set `meta.buildDocsInSandbox = false` fwiw.
