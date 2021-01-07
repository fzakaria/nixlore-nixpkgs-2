From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 18:46:23 +0000
Message-ID: <108562.rc553515011@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc553389761@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc553389761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553515011
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,91 @@
> [...]
> +, gnuplot
> +, texinfo
> +, nettle
> +}:
> +
> +let
> +
> +  isOctaveFull = octave.enableQt;

See https://github.com/NixOS/nixpkgs/pull/108562/commits/a9597730631bb5f8b0086a273811a930cbb7b6a0
