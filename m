From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: init at 0.13.0
Date: Sat, 26 Jun 2021 16:29:55 +0000
Message-ID: <128103.rc659189786@nixpkgs.nixlore.dev>
In-Reply-To: <128103.patch.5b3b8145bc25@nixpkgs.nixlore.dev>
References: <128103@nixpkgs.nixlore.dev> <128103.patch.5b3b8145bc25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128103#discussion_r659189786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, makeWrapper
> +}:
> +
> +let
> +  inherit (llvmPackages) stdenv;
> +
> +  # Don't forget to change this when updating.
> +  gitSha1 = "31989c9";

Do we really need the short sha? We could also just inject the version to make updates easier.
