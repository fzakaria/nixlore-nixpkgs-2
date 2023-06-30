From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 22:46:11 +0000
Message-ID: <240433.rc1248325993@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1247733469@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1247733469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248325993
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1,10 +1,34 @@
> [...]
> +#    has announced a release schedule of patch updates, wait until those are in nixpkgs. Otherwise,
> +#    the LLVM updates will have to go through staging instead of being merged into master; and
> +# 2. Fix the resulting breakage. Most things break due to additional warnings being turned into
> +#    errors or additional strictness applied by LLVM. Fixes may come in the form of disabling those
> +#    new warnings or by fixing the actual source (e.g., with a patch or update upstream). If the
> +#    fix is trivial (e.g., adding a missing int to an implicit declaration), it is better to fix
> +#    the problem instead of silencing the warning.
> +

I’ve move it out and also made reference to the Linux stdenv because it also has some good documentation. I’m going to mark this as resolved, but feel free to unresolve if you’d like to see additional changes.
