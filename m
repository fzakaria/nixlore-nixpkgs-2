From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: Add types for options
Date: Fri, 29 Jan 2021 10:35:11 +0000
Message-ID: <110131.rc566727674@nixpkgs.nixlore.dev>
In-Reply-To: <110131.rc566626877@nixpkgs.nixlore.dev>
References: <110131@nixpkgs.nixlore.dev> <110131.rc566626877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110131#discussion_r566727674
X-GitHub-Login: aanderse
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

Option descriptions are supposed to end in a period. They aren't a short description and can consist of multiple sentences.
