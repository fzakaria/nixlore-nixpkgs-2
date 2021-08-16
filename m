From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add declarative configuration
Date: Mon, 16 Aug 2021 16:01:49 +0000
Message-ID: <134252.rc689665009@nixpkgs.nixlore.dev>
In-Reply-To: <134252.rc689648905@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev> <134252.rc689648905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252#discussion_r689665009
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -39,6 +44,13 @@ in
>      services.nzbget = {
>        enable = mkEnableOption "NZBGet";
>  
> +      package = mkOption {

To allow for overrides. I thought of overriding the package by modifying the default config file to allow declarative configuration with the current module.
