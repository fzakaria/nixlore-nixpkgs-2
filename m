From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: better defaults for hardware acceleration
Date: Sat, 18 Jun 2022 15:10:55 +0000
Message-ID: <175439.rc900960322@nixpkgs.nixlore.dev>
In-Reply-To: <175439.patch.d09303b31d76@nixpkgs.nixlore.dev>
References: <175439@nixpkgs.nixlore.dev> <175439.patch.d09303b31d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175439#discussion_r900960322
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -49,56 +49,61 @@ in
> [...]
> +        Type = "simple";
>          User = cfg.user;
>          Group = cfg.group;
>          StateDirectory = "jellyfin";
>          StateDirectoryMode = "0700";
>          CacheDirectory = "jellyfin";
>          CacheDirectoryMode = "0700";
>          UMask = "0077";

Those are the only settings we add. Everything else should be pretty much the same as upstream.
