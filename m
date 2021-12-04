From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Sat, 04 Dec 2021 22:00:28 +0000
Message-ID: <148637.rc762470820@nixpkgs.nixlore.dev>
In-Reply-To: <148637.patch.5ce70619451a@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev> <148637.patch.5ce70619451a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#discussion_r762470820
X-GitHub-Login: pennae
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

```suggestion
        createTunDevice = i: nameValuePair "${i.name}-netdev"
```
did your editor indent this by mistake?
