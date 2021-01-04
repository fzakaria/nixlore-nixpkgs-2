From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: 4.1.0 -> 4.2.0
Date: Mon, 04 Jan 2021 23:23:53 +0000
Message-ID: <108309.rc551627280@nixpkgs.nixlore.dev>
In-Reply-To: <108309.rc551620254@nixpkgs.nixlore.dev>
References: <108309@nixpkgs.nixlore.dev> <108309.rc551620254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108309#discussion_r551627280
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -1,61 +1,110 @@
> [...]
> -, stdenv
> -, wayland
> +, libheif
>  }:
>  
> +let
> +  windowSystems = {
> +    x11 = {

We can actually remove the attrset altogether if we need to handle extra info later we can always change it since it's not a public api or anything.
