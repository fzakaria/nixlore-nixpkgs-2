From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrbayes: modernize
Date: Mon, 26 Jul 2021 09:40:03 +0000
Message-ID: <131531.rc676448566@nixpkgs.nixlore.dev>
In-Reply-To: <131531.patch.108ad942fbd0@nixpkgs.nixlore.dev>
References: <131531@nixpkgs.nixlore.dev> <131531.patch.108ad942fbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131531#discussion_r676448566
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mrbayes/default.nix b/pkgs/applications/science/biology/mrbayes/default.nix
> @@ -1,18 +1,34 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  # FIXME: replace Makefile so we can build MPI & MAC support
> +  pname = "mrbayes";
> +  version = "3.1.2";
>  
> -  name = "mrbayes-3.1.2";
>    src = fetchurl {

Let's fetch from Github: https://github.com/NBISweden/MrBayes
