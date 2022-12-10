From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minimal: remove environment.noXlibs true default
Date: Sat, 10 Dec 2022 15:09:00 +0000
Message-ID: <205318.rc1045096475@nixpkgs.nixlore.dev>
In-Reply-To: <205318.patch.0da0fdeb7eb2@nixpkgs.nixlore.dev>
References: <205318@nixpkgs.nixlore.dev> <205318.patch.0da0fdeb7eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205318#discussion_r1045096475
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
> @@ -3,19 +3,15 @@
>  
>  { config, lib, ... }:
>  
> -with lib;
> -
>  {
> -  environment.noXlibs = mkDefault true;

We should probably at least keep `fonts.fontconfig.enable = false;`
