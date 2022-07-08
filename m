From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 08 Jul 2022 09:31:29 +0000
Message-ID: <180598.rc916641889@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916632152@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916632152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r916641889
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alps/default.nix b/pkgs/servers/alps/default.nix
> @@ -15,10 +15,26 @@ buildGoModule rec {
> [...]
> +  outputs = [
> +    "out"
> +    "public"
> +  ];
> +
> +  ldflags = [
> +    "-X main.themesPath=${src}/themes"
> +    "-X main.pluginsPath=${src}/plugins"

The plugins seem to be working fine, tbh. As I am not that familiar with alps, I am not sure whether I would know if something wasn't working.
