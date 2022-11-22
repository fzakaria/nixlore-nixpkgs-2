From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 22 Nov 2022 19:23:21 +0000
Message-ID: <117126.rc1029738590@nixpkgs.nixlore.dev>
In-Reply-To: <117126.rc1029696770@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.rc1029696770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r1029738590
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -372,17 +379,19 @@ in {
>          };
>  
>          user = lib.mkOption {
> +          type = lib.types.nullOr lib.types.str;

Okay, I'll move it to a another PR.
