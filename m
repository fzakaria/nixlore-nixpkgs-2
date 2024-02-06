From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Tue, 06 Feb 2024 05:44:41 +0000
Message-ID: <149715.rc1479247467@nixpkgs.nixlore.dev>
In-Reply-To: <149715.rc1160744379@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev> <149715.rc1160744379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#discussion_r1479247467
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -55,45 +58,6 @@ in
>          StateDirectory = "jellyfin";
>          CacheDirectory = "jellyfin";
>          ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";

I've opened a [PR](https://github.com/NixOS/nixpkgs/pull/277220) to add this option and more before I was aware of this draft, hopefully nothing that'll get in the way here.
