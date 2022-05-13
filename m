From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Fri, 13 May 2022 13:54:48 +0000
Message-ID: <172136.rc872426650@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc872382257@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc872382257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r872426650
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
> @@ -0,0 +1,192 @@
> [...]
> +  # This is primarily an IO bound build; there's little benefit to building remotely
> +  preferLocalBuild = true;
> +
> +  # All binaries are already stripped
> +  dontStrip = true;
> +
> +  # NOTE: Some deps are still not found; ignore for now
> +  autoPatchelfIgnoreMissingDeps = true;

That line of code already existed when I became the maintainer, so I do not have a list either. Mathematica is a vast, versatile program, and my daily use cases only cover a teeny tiny portion of its features. It is better to let the package grow with time after people find other unusable issues.
