From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/unifi-video: add deprecation warning for openFirewall
Date: Sun, 27 Mar 2022 12:06:56 +0000
Message-ID: <164377.rc835897394@nixpkgs.nixlore.dev>
In-Reply-To: <164377.patch.33b04f2a80aa@nixpkgs.nixlore.dev>
References: <164377@nixpkgs.nixlore.dev> <164377.patch.33b04f2a80aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164377#discussion_r835897394
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/unifi-video.nix b/nixos/modules/services/video/unifi-video.nix
> @@ -91,98 +91,102 @@ let
> [...]
>  
> -config = mkIf cfg.enable {
> -  users = {
> -    users.unifi-video = {
> +    users.users.unifi-video = {
>        description = "UniFi Video controller daemon user";
> -      home = stateDir;
> +      home = "${stateDir}";

that could've stayed how it was :)
