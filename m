From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Mon, 15 Nov 2021 12:25:01 +0000
Message-ID: <131891.rc749279273@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc748920673@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc748920673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r749279273
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/makeicns/default.nix b/pkgs/applications/graphics/makeicns/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  dontConfigure = true;
> +
> +  buildInputs = [ Foundation AppKit Cocoa ];
> +
> +  patches = [
> +    ./patch-IconFamily.m.diff

This will now be removed since `makeicns` has been removed from the PR.
