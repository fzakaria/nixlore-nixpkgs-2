From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Fri, 07 Apr 2023 14:34:13 +0000
Message-ID: <149715.rc1160744379@nixpkgs.nixlore.dev>
In-Reply-To: <149715.patch.96aa376ac409@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev> <149715.patch.96aa376ac409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#discussion_r1160744379
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -55,45 +58,6 @@ in
>          StateDirectory = "jellyfin";
>          CacheDirectory = "jellyfin";
>          ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";

Shouldn't the `dataDir` be exposed like in other services? https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/readarr.nix#L66
