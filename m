From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Ensure no passwordFile if local db deployment
Date: Sat, 04 Dec 2021 18:01:50 +0000
Message-ID: <148613.rc762450357@nixpkgs.nixlore.dev>
In-Reply-To: <148613@nixpkgs.nixlore.dev>
References: <148613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148613#discussion_r762450357
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -11,13 +11,13 @@
>  
>  buildGoModule rec {
>    pname = "opensnitch";
> -  version = "1.3.6";
> +  version = "1.4.3";

I think this is not supposed to be here
