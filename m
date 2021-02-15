From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.5.2 -> 1.8.3
Date: Mon, 15 Feb 2021 21:08:44 +0000
Message-ID: <111006.rc576422964@nixpkgs.nixlore.dev>
In-Reply-To: <111006.rc566069138@nixpkgs.nixlore.dev>
References: <111006@nixpkgs.nixlore.dev> <111006.rc566069138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111006#discussion_r576422964
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fwup/default.nix b/pkgs/tools/misc/fwup/default.nix
> @@ -1,26 +1,49 @@
> [...]
> +, pkg-config
> +, stdenv
> +, unzip
> +, which
> +, xdelta
> +, zip
> +, zlib
> +}:

Guess we are looking at `isort`-style sorting here. I can arrange the inputs in that way.
