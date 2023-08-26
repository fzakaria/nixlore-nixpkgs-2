From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added security to hardened.nix profile
Date: Sat, 26 Aug 2023 14:30:17 +0000
Message-ID: <248060.rc1306449359@nixpkgs.nixlore.dev>
In-Reply-To: <248060.patch.e90c4ba53d5b@nixpkgs.nixlore.dev>
References: <248060@nixpkgs.nixlore.dev> <248060.patch.e90c4ba53d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248060#discussion_r1306449359
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -30,6 +27,8 @@ with lib;
>  
>    security.forcePageTableIsolation = mkDefault true;
>  
> +  security.sudo.execWheelOnly = true;

This should use mkDefault.
