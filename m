From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Sun, 05 Dec 2021 08:22:24 +0000
Message-ID: <148637.rc762527190@nixpkgs.nixlore.dev>
In-Reply-To: <148637.rc762470820@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev> <148637.rc762470820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#discussion_r762527190
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -253,7 +253,11 @@ let
>              '';
>            };
>  
> -        createTunDevice = i: nameValuePair "${i.name}-netdev"
> +          createTunDevice = i: nameValuePair "${i.name}-netdev"

Whops. Yeah my editor added the indent.  Removed.
