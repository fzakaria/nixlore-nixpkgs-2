From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: better defaults for hardware acceleration
Date: Mon, 04 Jul 2022 12:25:15 +0000
Message-ID: <175439.rc912952363@nixpkgs.nixlore.dev>
In-Reply-To: <175439.rc912516518@nixpkgs.nixlore.dev>
References: <175439@nixpkgs.nixlore.dev> <175439.rc912516518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175439#discussion_r912952363
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -49,56 +49,61 @@ in
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
>  
> +      # This is mostly follows: https://github.com/jellyfin/jellyfin/blob/master/debian/jellyfin.service

Looks like they dropped stuff again from debian.
