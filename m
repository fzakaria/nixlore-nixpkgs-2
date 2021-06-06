From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 06 Jun 2021 16:20:02 +0000
Message-ID: <123287.rc646154828@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc643103620@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc643103620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r646154828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +, espeak-classic
> +
> +#
> +, withLibmagic ? true
> +, file
> +
> +#
> +, withTesseractAndLeptonica ? true

The names are self describing and we normally don't document things that are clear. Also this stretches the file quite a bit.
