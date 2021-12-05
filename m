From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/*: add trivial defaultText to options where applicable
Date: Sun, 05 Dec 2021 23:32:35 +0000
Message-ID: <147441.rc762633111@nixpkgs.nixlore.dev>
In-Reply-To: <147441.rc762631719@nixpkgs.nixlore.dev>
References: <147441@nixpkgs.nixlore.dev> <147441.rc762631719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147441#discussion_r762633111
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -37,7 +37,7 @@ in
>          type = listOfMaintainers;
>          internal = true;
>          default = [];
> -        example = [ lib.maintainers.all ];
> +        example = literalExpression ''[ lib.maintainers.all ]'';

it is. we didn't change the existing value here because it seems to be never shown anywhere (the option being internal).
