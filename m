From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdrift: migrate to scons_latest
Date: Fri, 06 Jan 2023 15:31:55 +0000
Message-ID: <209320.rc1063536876@nixpkgs.nixlore.dev>
In-Reply-To: <209320.rc1063522525@nixpkgs.nixlore.dev>
References: <209320@nixpkgs.nixlore.dev> <209320.rc1063522525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209320#discussion_r1063536876
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vdrift/default.nix b/pkgs/games/vdrift/default.nix
> @@ -33,10 +34,22 @@ let
> [...]
> +        url = "https://github.com/VDrift/vdrift/commit/2f1f72f2a7ce992b0aad30dc55509b966d1bb63d.patch";
> +        sha256 = "sha256-gpIB95b1s+wpThbNMFXyftBPXkZs9SIjuCcvt068uR8=";
> +      })
> +      (fetchpatch {
> +        name = "sconstruct-python-3-fix.patch";
> +        url = "https://github.com/VDrift/vdrift/commit/7d04c723a165109e015204642f4984a1a4452ccb.patch";
> +        sha256 = "sha256-ASEV46HnR90HXqI9SgHmkH2bPy5Y+vWN57vEN4hJMts=";
> +      })

The latest version crashes on my machine, so I prefer to leave the work to the maintainer.
