From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Make build against libupnp 1.14 ok
Date: Tue, 06 Oct 2020 21:25:19 +0000
Message-ID: <99899.rc500605038@nixpkgs.nixlore.dev>
In-Reply-To: <99899.rc500591366@nixpkgs.nixlore.dev>
References: <99899@nixpkgs.nixlore.dev> <99899.rc500591366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99899#discussion_r500605038
X-GitHub-Login: ardumont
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

yes, it has "nothing" to do with the bump.
My thought process is about "showing it works" so i included the commit which modifies the version of it.
I'll remove that commit.
