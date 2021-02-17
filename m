From: "arthurteisseire" <arthurteisseire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-sha: init at 1.13
Date: Wed, 17 Feb 2021 14:47:11 +0000
Message-ID: <113221.rc577670820@nixpkgs.nixlore.dev>
In-Reply-To: <113221.rc576824585@nixpkgs.nixlore.dev>
References: <113221@nixpkgs.nixlore.dev> <113221.rc576824585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113221#discussion_r577670820
X-GitHub-Login: arthurteisseire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sha/default.nix b/pkgs/development/ocaml-modules/sha/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  useDune2 = true;
> +
> +  src = fetchgit {
> +    url = "https://github.com/arthurteisseire/ocaml-${pname}.git";
> +    sha256 = "1nfirappw3kspf45vp6f78lg36ksk30d7b2c7ymzqw71hybazs26";
> +    rev = "355de5cba805b2d79e51a2636c2056e72f3f1136";
> +  };

I didn't managed to make it working without a patch when I was doing my PR but now it seems to work. Don't know why but the less there is, the better it is :)
