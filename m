From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Sat, 08 Apr 2023 17:37:47 +0000
Message-ID: <149715.rc1161138457@nixpkgs.nixlore.dev>
In-Reply-To: <149715.rc1160744379@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev> <149715.rc1160744379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#discussion_r1161138457
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -55,45 +58,6 @@ in
>          StateDirectory = "jellyfin";
>          CacheDirectory = "jellyfin";
>          ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";

I regularly use it to move data to a different mount as I don't like mixing folders and mounts inside `/var/lib`
