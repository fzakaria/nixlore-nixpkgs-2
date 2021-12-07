From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: Type some more options
Date: Tue, 07 Dec 2021 19:34:18 +0000
Message-ID: <149415.rc764303870@nixpkgs.nixlore.dev>
In-Reply-To: <149415@nixpkgs.nixlore.dev>
References: <149415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149415#discussion_r764303870
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
> @@ -247,6 +247,7 @@ let
>  
>        children = mkOption {
>          default = {};
> +        type = types.attrsOf types.unspecified;

this one is unnecesssary, L206 sets the type to something meaningful
