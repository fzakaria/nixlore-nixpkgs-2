From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule: 2.3.2 -> unstable-20201006
Date: Tue, 06 Oct 2020 20:47:52 +0000
Message-ID: <99893.rc500586068@nixpkgs.nixlore.dev>
In-Reply-To: <99893.r503346118@nixpkgs.nixlore.dev>
References: <99893@nixpkgs.nixlore.dev> <99893.r503346118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99893#discussion_r500586068
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pupnp/default.nix b/pkgs/development/libraries/pupnp/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libupnp";
> -  version = "1.12.0";
> +  version = "1.14.0";

This should be removed from this PR (done in #93048).
