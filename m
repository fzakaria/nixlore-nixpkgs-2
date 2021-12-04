From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 14:08:33 +0000
Message-ID: <148541.rc762430215@nixpkgs.nixlore.dev>
In-Reply-To: <148541.r823272118@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.r823272118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762430215
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -352,6 +352,7 @@ in
>        moonraker = 320;
>        distcc = 321;
>        webdav = 322;
> +      asf = 323;

See https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md as to why you should not do this. Use `users.users.asf.isSystemUser = true;` instead.
