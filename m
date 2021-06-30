From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: init at 0.13.0
Date: Wed, 30 Jun 2021 00:22:42 +0000
Message-ID: <128103.rc661046628@nixpkgs.nixlore.dev>
In-Reply-To: <128103.rc659189786@nixpkgs.nixlore.dev>
References: <128103@nixpkgs.nixlore.dev> <128103.rc659189786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128103#discussion_r661046628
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

No. We could just leave it empty to make it simpler.
