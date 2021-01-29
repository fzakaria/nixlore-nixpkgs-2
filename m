From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: Add types for options
Date: Fri, 29 Jan 2021 07:31:23 +0000
Message-ID: <110131.rc566626877@nixpkgs.nixlore.dev>
In-Reply-To: <110131.patch.2800882b4ba4@nixpkgs.nixlore.dev>
References: <110131@nixpkgs.nixlore.dev> <110131.patch.2800882b4ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110131#discussion_r566626877
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -8,6 +8,35 @@ let
>  
>    bindUser = "named";
>  
> +  bindZoneOptions = {
> +    name = mkOption {
> +      type = types.str;
> +      description = "Name of the zone.";

please remove trailing dots
