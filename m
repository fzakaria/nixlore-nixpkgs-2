From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liana: init at 2.0
Date: Sun, 03 Sep 2023 13:45:53 +0000
Message-ID: <252917.rc1314262063@nixpkgs.nixlore.dev>
In-Reply-To: <252917.r1608529768@nixpkgs.nixlore.dev>
References: <252917@nixpkgs.nixlore.dev> <252917.r1608529768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252917#discussion_r1314262063
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/liana/default.nix b/pkgs/applications/blockchains/liana/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  buildInputs = [
> +    expat
> +    fontconfig
> +    freetype
> +    freetype.dev
> +    libGL
> +    pkg-config

Is this really needed in `buildInputs` as well? Can you try it without this?
