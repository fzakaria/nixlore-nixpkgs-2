From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 30 Jan 2023 10:54:10 +0000
Message-ID: <210685.rc1090464875@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1089816321@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1089816321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1090464875
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/julia-packages.nix b/pkgs/top-level/julia-packages.nix
> @@ -0,0 +1,60 @@
> +{ pkgs
> +, lib
> +, stdenv
> +, newScope
> +, julia
> +}:
> +
> +with lib;

OK, I'll change that.
